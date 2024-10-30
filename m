From: "kazikcz" <kazikcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/iso-image: can't nixos-rebuild switch. Failed to install bootloader
Date: Wed, 30 Oct 2024 16:40:08 +0000
Message-ID: <344535.c2447760645@nixpkgs.nixlore.dev>
In-Reply-To: <344535@nixpkgs.nixlore.dev>
References: <344535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344535#issuecomment-2447760645
X-GitHub-Login: kazikcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've run into the same problem on Pinephone with nixos-mobile.

After digging a little bit it seems the new Rust version of switch-to-configuration (switch-to-configuration-ng, which replaced switch-to-configuration.pl in early September as far as I can tell from the git log) introduced some incompatibility.

What I found is the perl version used to system() the system.build.installBootLoader value. This value, by default, is a shell expression with echo + true. If I override the installBootLoader like so:
```
system.build.installBootLoader = "${pkgs.coreutils}/bin/true";
```
the problem ("Failed to install bootloader") goes away.

Looking at the rust implementation, it does _not_ do system(). Instead, it splits the installBootLoader into slices on whitespace, and exec() that (+ trailing "toplevel" argument). IOW it's not doing the same thing the perl script did.

I'm not sure if this was intentional and I don't fully get it why it would fail (tokenizing the default string as exec() manually works..), but it does seem it might've been a dead spot because documentation of installBootLoader (still) explicitly mentions  switch-to-configuration.pl.

The original switch-to-configuration.pl was supposedly passing an $out argument at the end of the shell expression, so "true" was supposed to (silently) be fed that argument.

It'd be best someone who's driving the rust implementation effort chimes in on this. @emilazy ?
