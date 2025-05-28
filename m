From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Wed, 28 May 2025 22:09:46 +0000
Message-ID: <361571.c2917726704@nixpkgs.nixlore.dev>
In-Reply-To: <361571@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#issuecomment-2917726704
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Hey @evilbulgarian, so I added the option `services.pihole-ftl.useDnsmasqConfig` which is essentially for the purpose of migrating from plain dnsmasq.
> > > It'll merge `services.dnsmasq.settings` into your pihole options. It's not perfect, because pihole generates some dnsmasq config of its own, which may cause it to fall over and complain about duplicate options.
> > > So you might have to disable a line or two in your dnsmasq settings to make it happy.
> > > The pihole GUI probably won't be fully accurate because it pulls from pihole.toml, but everything should still work just fine.
> > > We could probably spend some time getting the imported dnsmasq settings to play nice with pihole's generated config, but that could be left as a later improvement.
> > 
> > 
> > nice great to see you already thought of it! will test it out.
> 
> ```
> 
>        error: undefined variable 'dnsmasqConf'
>        at /nix/store/plqfl5r05rihwsx3gd0dibydkypbwjys-source/nixos/modules/services/networking/pihole-ftl.nix:246:39:
>           245|       (lib.optionalAttrs cfg.useDnsmasqConfig {
>           246|         misc.dnsmasq_lines = lib.pipe dnsmasqConf [
>              |                                       ^
>           247|           builtins.readFile
> ```
> 
> error I am getting once I set the flag you mentioned @williamvds. I will try and debug and fix and will submit PR if I figure it out.

Sorry, that was my mistake. A local bodge from when I was maintaining the package in a separate repo snuck in to the commit. I've pushed a fix
