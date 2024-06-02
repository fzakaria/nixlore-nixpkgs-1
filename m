From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/systemd: link user-generators
Date: Sun, 02 Jun 2024 20:08:35 +0000
Message-ID: <316168.rc1623644837@nixpkgs.nixlore.dev>
In-Reply-To: <316168.patch.fbbc41f7daea@nixpkgs.nixlore.dev>
References: <316168@nixpkgs.nixlore.dev> <316168.patch.fbbc41f7daea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316168#discussion_r1623644837
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -503,16 +503,16 @@ in
>      environment.systemPackages = [ cfg.package ];
>  
>      environment.etc = let
> -      # generate contents for /etc/systemd/system-${type} from attrset of links and packages
> -      hooks = type: links: pkgs.runCommand "system-${type}" {
> +      # generate contents for /etc/systemd/${scope}-${type} from attrset of links and packages

Hmmh, `scope` is a bit of a [misleading name[(https://www.freedesktop.org/software/systemd/man/latest/systemd.scope.htm), especially in systemd context.

https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html#Unit%20File%20Load%20Path distinguishes between "user mode" and "system mode", maybe call this "mode", or just make a single dir/path argument instead of `${scope}-${type}` (my preference)?
