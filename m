From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make NixOS/nixpkgs Flake pure
Date: Fri, 07 Jun 2024 02:09:43 +0000
Message-ID: <317772.rc1630533870@nixpkgs.nixlore.dev>
In-Reply-To: <317772.rc1630528930@nixpkgs.nixlore.dev>
References: <317772@nixpkgs.nixlore.dev> <317772.rc1630528930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317772#discussion_r1630533870
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -8,7 +8,16 @@
> [...]
> +  outPath = (import ../../lib).cleanSource ../..;
> +  revCount = 1234;
> +  shortRev = "abcdef";
> +  revision = "0000000000000000000000000000000000000000";
> +  legacyPackages.${system} = import ../.. {
> +    inherit system;
> +  };
> +}

> Not sure what you mean, I just tested `nix-build pkgs/top-level/release.nix -A manual` and it works fine without this change (removing the `legacyPackages`). It doesn't appear to be used anywhere

Huh, must've been a leftover change when I was working on trying to get things working.
