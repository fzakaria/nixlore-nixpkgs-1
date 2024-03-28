From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Thu, 28 Mar 2024 13:31:53 +0000
Message-ID: <296679.c2025197574@nixpkgs.nixlore.dev>
In-Reply-To: <296679@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#issuecomment-2025197574
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Casey Link ***@***.***> writes:

>> After having to go through the service docs and actually getting the bloody thing to start up has me unsure on `ocis-init.service`. We want users to be configuring their ADMIN_PASSWORD declaratively and put it in their config using something like sops-nix/agenix. Running an imperative operation that creates a config, which can easily get lost/moved/deleted in sea of other files (e.g. impermanence) is undesired, especially for a service that is intended to not lose users' files, that'd be ironic :)
>
> Running the `ocis init` command (which is what the `ocis-init.service` does) is required *regardless* of if we provide an option to set the admin password. It generates a bunch of stuff in `/var/lib/ocis/config` (and other subdirs) needed for the system to start properly (see the getting started docs: https://owncloud.dev/ocis/getting-started/).

Pretty sure `ocis init` is not *required*. What is required is the
values of environment variables. We know that because the module test as
it is right now runs without ever invoking `ocis init` :)

> We don't have to run this command, but then user intervention is required before they have a working ocis instance. If we don't run the command, then they would have to run it themselves.
>
> There's plenty of examples in `nixos/modules/*` of similiar type services (just grep for "-init.service" or "init-.*.service"), so I think this is a well established convention.

Yes, but I'd rather the user be made aware of these than have them
hidden away. The list of envvars in module test are the bare minimum it
takes for the services to start. How about, instead of taking the
visibility of everything away, we set the envvars to null, and either
warn or better, error out if the service is enabled without also setting
these envvars?

Let me try to explain this better in next section:

> I do understand your point about imperatively creating a config, but:
>
> 1. All the options that the user can specify with `cfg.settings` override whatever `ocis init` creates in the config file.. so one can still declaratively manage the config with nixos (win!)
> 2. Re sea-of-files/impermanence this is a good point, but the config is created inside the state dir, which has to be persisted anyways (other wise all the files go poof on the next reboot). *And* the created config is in the state dir, so there's no extra runtime path that you have to backup or worry about (like if it wrote something in `/etc`)
> 3. I think it is a much nicer user experience (and also in-line with other nixos modules) that with a config as simple as
>
>     ```
>     services.ocis = {
>         enable = true;
>         settings = {
>           OCIS_INSECURE = "true";
>         };
>     };
>
>     ```
>
>     ... you get a working ocis instance.

Hmm.. This does look nice, but I'm not convinced. As an admin, I want to
be aware of security implications, have good secure defaults AND get to
decide my own risk factor.

Coming to earlier point, if we error out on null variables:

1. we tell user immediately, at the `nixos-rebuild` what they are
missing and what needs to be done. No need to go digging application
docs.

2. It promotes good defaults, by not setting insecure values without
explicit user intervention. We can also have the error docstring point
towards the envvars being included in `environmentFile` instead of
`settings`.

3. Preserves user agency in picking bad/insecure defaults. If I, as a
user want the passwords to be world readable nix store because I protect
it other ways, or that I know all code running on my machine is fully
vetted or that I just want to watch my system burn, the system should *NOT*
be making that decision for me.

4. Provide granularity. As extension of (3.), the user gets to decide
what secrets they want to clutch close to their chests and what they
don't care about for whatever reason.

In nutshell, secure by default + full user agency.

> 4. Nearly everything about nixos modules is hiding imperative actions and instead presenting a nice beautiful declarative interface, so IMO this is doing exactly that.

Disagree. I see nixos modules as 'handling' imperative actions, not
'hiding' them. I still tell the system what I want, system takes care of
'how'. Sounds pedantic, but please entertain me anyway.

For example, my concern with your earlier code snippet is that it tells
me things are insecure, but doesn't tell me why, or how much, or how to
make it secure. The default yaml created by `ocis init` for
fullstack config is big, and the `OCIS_INSECURE` option doesn't tell
user the breadth of choices that are being made for them.

> As for the `cfg.adminPasswordFile` option itself: that option precisely allows the user to use sops/agenix, etc to declaratively specify their admin password (in fact i use sops-nix in my local testing).

I'm guessing this is part of your suggested changes (sorry, haven't been
able to check), but we already have `environmentFile` which serves the same
purpose. Please correct me if wrong.
--
