From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Thu, 28 Mar 2024 19:13:26 +0000
Message-ID: <296679.c2025928188@nixpkgs.nixlore.dev>
In-Reply-To: <296679@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#issuecomment-2025928188
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Just want to add, great response, thanks!

Combining both replies:

> Yes, I like this approach.
>
> I guess I prefer to treat all those config values that `init` generates as
> *data* and not config. Because in most situations you don't need to change them,
> and they can be automatically generated (versus *actual config* like hostname,
> port, etc)

I see now where you're coming from. The point of contention is that ocis
uses envvars to store both config AND data. But that is for different
mail :p

> So yes, let's move forward with your suggestion.
>
> 1. Default those settings to `null`, but assert they are `!= null`
> 2. .. UNLESS something like `services.ocis.generateInitialSecrets = true;`
> 3. Separate from 1 and 2 is `services.ocis.insecure = true/false;` to manage
> those variables that let you get running quickly without a cert (which is useful
> for people just getting started)

Looks good!

> The `insecure` flag can always be turned off once the user sets up their certs..
> or could never be turned off if they are using a reverse proxy for TLS
> termination.
>
> Documentation here is important like you said.

Yeah, this whole thing needs elaborate docstrings everywhere, something
to note, and we do not want the module to go in stable release without.

> Migrating from `services.ocis.generateInitialSecrets = true;` to `false` isn't
> straightforward, the user will have to go find the config file and copy paste
> all those values into the right env setting in their `environmentFile`.  The
> mapping between the yaml name and the env var name isn't obvious without reading
> the docs.

I'm still trying to think how this can be presented to the user.
Docstrings is one thing, but we want real feedback on what state is
being changed when it is being changed.

e.g. docstring can tell user /before/ adding to config what value they
override. But it gives bad (no) feedback when in 6 months when user
comes back to config for changing something and of course, config
doesn't have docstrings. So now user again has to go to module doc, read
all the options they have enabled (including `generateInitialSecrets`),
infer the yaml file location, read that, and add another variable to
override it. Lots of words to say I see 2 issues:

1. envvar names and YAML values do NOT always map cleanly and
transparently. e.g. OCIS_JWT_SECRET applies to all services as the
documentation says, but OCIS_PASSWORD doesn't.

2. when the user returns to make a change, the `generateInitialSecrets`
option could have already been disabled or even removed. Now the user
has a state they depend on, but not cleanly reflected in config. Since
we are (and can) only asserting limited number of bare minimum envvars,
this creates an information asymmetry in actual state vs what the config
describes.

Considering second point in particular, I think it would be rather
prudent if we scrap envvars entirely, and instead use the `settings`
option to generate YAML instead. This solves both problems immediately:

1. What is in config maps cleanly to yaml. This makes it dead easy to
compare the Nix code to YAML in service documentation. Also allows
de-duplication of common values.

2. If the module had `generateInitialSecrets = true` at any point in
past, the user is clearly using it. If they now try to override
particular values via `settings` there is a conflict, and immediate
feedback to user on what file will be replaced, at which point user can
see what the state of config + data actually is.

(2.) is bit problematic, because there is no gradual override of values,
but all-or-nothing. I think that is okay, because now the user can make
the decision about wanting to replace single value in YAML directly, or
putting entire YAML in config, or deploy it via sops/age. Less
convenient, more explicit. Would like to know what you think on this.

> Not to further complicate things.. but I just went and looked at my own prod
> instances of ocis (I have several, not running on nixos, something I hope to
> change :D).

Had you lead with this, I'd have probably bowed out long ago :p Thanks for
being cool :)

> In order to get ocis to work properly with my IDP (like keycloak) I had to
> supply a
> [`config/proxy.yaml`](https://doc.owncloud.com/ocis/next/deployment/services/s-list/proxy.html#automatic-role-assignments)
> file to set some settings that are *not* available to set as environment
> variables.

Sigh, why do oC folks make these questionable decisions? Nevermind, back
to topic..

> In our current version of the module there is no easy way to drop config a file
> into `/var/lib/ocis/config`.
>
> Some options here:
>
> 1. We move `OCIS_CONFIG_DIR` to `/etc/ocis`
>     * technically I guess this is already possible by overriding `OCIS_CONFIG_DIR` in my settings
>     * this lets the admin (or the module) use `environment.etc` to populate extra config files.
>
> 2. We add something like `services.ocis.configFiles` (`type = types.listOf types.path;`) that copies them for you.
>    * How would the module copy them? It would be some sort of nasty symlink or runtime `install ...` script. Not a fan of this option
>
>What if we need to specify a config file that contains secrets? OCIS
>currently doesn't let us specify the actual path of `proxy.yaml` only the `OCIS_CONFIG_DIR`.

I quite like 2 actually. We can have a service option to specify origin path for proxy.yaml and
Nix can symlink it at runtime. The option docstring can have same
warning about being world readable unless encrypted yadda yadda. I think
that is good enough.

--
