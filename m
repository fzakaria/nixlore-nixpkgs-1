From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Prevent some rebuilds for future Nix reformats
Date: Tue, 16 Jul 2024 18:38:06 +0000
Message-ID: <326430.rc1679891836@nixpkgs.nixlore.dev>
In-Reply-To: <326430.patch.65e714303940@nixpkgs.nixlore.dev>
References: <326430@nixpkgs.nixlore.dev> <326430.patch.65e714303940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326430#discussion_r1679891836
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/info/relaxedsandbox.nix b/pkgs/tools/nix/info/relaxedsandbox.nix
> @@ -1,12 +1,9 @@
> [...]
> -    set -x
> -    # no cache: ${toString builtins.currentTime}
> -    test -d "$(dirname "$out")/../var/nix"
> -    touch $out
> -  ''
> +  pkgs = import <nixpkgs> { };
> +in
> +pkgs.runCommand "diagnostics-sandbox" { __noChroot = true; } ''

Do we really need to collapse this attrset into a single line format?
This will add a bunch of diff noise when new attrset are added, won't it?
