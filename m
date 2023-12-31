From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Guidelines / Recommendations for when to configure nginx in a service module?
Date: Sun, 31 Dec 2023 02:36:30 +0000
Message-ID: <277723.c1872652777@nixpkgs.nixlore.dev>
In-Reply-To: <277723@nixpkgs.nixlore.dev>
References: <277723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277723#issuecomment-1872652777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> prohibit modules to provide nginx configurations for services that have their own server builtin (e.g. nodejs, uwsgi, Go/Rust binaries).

I would probably add to that if the config is just proxyPass. Those could still require plentiful of locations. Also configuring TLS for each of those services is a pain and just using nginx for everything is easier.

> * we may want to consider doing that in its own module (something like `services.nginx-vhosts.matrix-synapse`?

I don't think we gain much by that move other than that it might be forgotten to be updated.

> That way it might also be possible to point the proxyPass to a different machine).

That should probably be some kind of variable or nginx should be of the freeform type.
Also I don't want to support more remote types of deployment because we don't have full control over that in code.

> either provide the standard configuration from upstream or try to do as few things as possible.
> 
>     * does that mean we still enable TLS by default?

Upstreams default vary from pretty good to outright dangerous and bad. Just copying upstream will usually not do it especially if we run postgres and phpfpm instead of dusted apache.

Also nudging people to do TLS is probably a good idea.

---

I think most problems we have boil down to nginx not being of a freeform type and having way to many specific settings for specific things that in the end just concats strings. 

Many of nginx' settings can only be set once per layer and otherwise crash nginx outright. It should be pretty easy to convert those to a freeform type. Some settings like add_header can be defined multiple times. If we had a type we could replace all the extraConfig and common options with, then extending the nginx config would be easy and providing good defaults, too.

Then we could easily implement options like HSTS by default by creating a new option which writes into every block where headers are added.

Right now the recommended* options already have that problem. If you need to change any option in there, you need to turn of the config, cop it's content and change the one setting you wanted to change.

(Sidenote: I also recently noticed that headers are not propagated down layers and if a new add_header is written, then all before are ignored.)

---

If we rewrite the nginx module to freeform, we probably need some more sophisticated types which know at which level they are (http,server,location,etc), if the option is valid for there (we could only do that for the most common ones), if it can be written once or multiple times and then we could move all the specifics like ACME into smaller submodules which use those types.

---

Or maybe we just write down what modules are expected to do with nginx configs and that except location blocks and the necessary configuration nothing should be added.

---

I've just recently discovered that you can easily expand the virtualHost/locations options in your own modules https://github.com/SuperSandro2000/nixos-modules/blob/master/modules/nginx.nix#L77-L79 .

Maybe doing this as an addon to the nginx module would also be an idea?

I really don't know whats the best option, but we should kick out some of the feature creep we have accumulated over the years.
