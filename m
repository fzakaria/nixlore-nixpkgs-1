From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Sat, 27 Jan 2024 18:20:11 +0000
Message-ID: <270727.c1913282862@nixpkgs.nixlore.dev>
In-Reply-To: <270727@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#issuecomment-1913282862
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > because the generated dump contains duplicates
> 
> I don't see any duplicates in the dump. The dump has to explicitly list the directories first if that's what you mean. But that's intended.

Well not literal duplicates but e.g. having both `//X11/xorg.conf.d` and `/X11/xorg.conf.d` appears to cause problems (because they normalize to the same path I think).

> 
> I wonder, however, why there are two slashes in front of X11.
> 
My guess is that the double slashes come from [here](https://github.com/nikstur/nixpkgs/blob/1f65b34e999760470208af94cd208ea3f9da0c47/nixos/modules/system/etc/build-composefs-dump.py#L61)

> Can you share a config that produces this behaviour?

Very far from a minimal repro, but there you go:
```sh
git clone --branch repro-270727 https://gitlab.com/xaverdh/my-nixos-config && cd my-nixos-config && nix build .#nixosConfigurations.pegasus.config.system.build.toplevel
```
