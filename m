From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luanti: null context when constructing CivetServer
Date: Sat, 19 Apr 2025 18:32:27 +0000
Message-ID: <383670.c2816817797@nixpkgs.nixlore.dev>
In-Reply-To: <383670@nixpkgs.nixlore.dev>
References: <383670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383670#issuecomment-2816817797
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related to: https://github.com/luanti-org/luanti/issues/14036
Users unaware Prometheus listener was occupying a port

---

Is it possible to disable prometheus at runtime with config or flags? I've not found an option

or can you only change the listen address via config?
https://github.com/luanti-org/luanti/blob/0695541bf59b305cc6661deb5d57a30e92cb9c6c/minetest.conf.example#L2934-L2941

---

I'm glad you've identified the blocker and have found workarounds.

`services.minetest-server.port` wouldn't be an appropriate port to use for this because minetest/luanti itself would need the port, they wouldn't share it.
AFAICT `services.minetest-server.config.prometheus_listener_address = "127.0.0.1:30009";` would be enough to change the port to `30009`.

Since there would be a port collision on `30000` when running multiple luanti servers at the same time with the default config with *any* copy of luanti correctly built with prometheus support I'm going to close this on the nixpkgs/NixOS side.
It may be worth adding feature requests upstream for easier configuration of the prometheus port or disabling prometheus at runtime.
The issue I linked above asks for a better log to mention prometheus is running which should also be helpful

You raise a good point about not being able to easily swap the luanti package used. I've opened #400136 to address that and renaming the `minetest-server` module.

---

I can't speak for the maintainers of the nginx nixos module, but it's not a particularly recommended or common strategy to run multiple nginx instances on one host.
It's almost always capable of serving your needs with separate server definitions/blocks in one configuration.

> > [...] Can I run multiple nginx in a server? One server [will] be used for mp4
> > streaming and the other one will be used for web server. Is it a good idea
> > to use multiple nginx in a server? [...]
>
> Sure you can. But I wouldn't advise it. nginx is extremely efficient.
> You should be able to handle both needs using the same instance.

https://mailman.nginx.org/pipermail/nginx/2010-January/018252.html


> > Yes, I was asking about multiple nginx instances :-). Thanks anyway.
> >
> > I will think about it. Since I just afraid if there is any problem for 
> > the streaming server, my web server will still running if I got 2 
> > nginx instances :-).
>
> If you really did want to have two servers running, then you would need 
separate IP addresses on which to bind, or have them bound to different 
ports.  You'd also need to specify both the IP addresses and ports in 
the listen directive.
> 
> You're probably better running just one instance of Nginx and multiple 
'server' definitions though.

https://mailman.nginx.org/pipermail/nginx/2010-January/018259.html

The nixos modules which provide methods to define multiple instances e.g. authelia, redis, etc. are usually explicitly intended to be used that way.

Where you want to leverage nixos modules but need to have multiple instances I'd advise nixos containers. Otherwise you might want to look at OCI containers either by hand, with compose, or via nixos config.

NixOS's minecraft module is also single instance. I don't think there are plans to adjust the module to be multi instance.

If you want further management of many game servers you might want a panel like [Pterodactyl](https://pterodactyl.io/) (wouldn't support NixOS "bare-metal" right now but you could run in OCI Containers)
