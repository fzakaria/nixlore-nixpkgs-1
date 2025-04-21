From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apparmor: 4.0.3 -> 4.1.0, rewrite
Date: Mon, 21 Apr 2025 10:49:14 +0000
Message-ID: <400430.rc2052253350@nixpkgs.nixlore.dev>
In-Reply-To: <400430.rc2052247659@nixpkgs.nixlore.dev>
References: <400430@nixpkgs.nixlore.dev> <400430.rc2052247659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400430#discussion_r2052253350
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12689,16 +12689,7 @@ with pkgs;
> [...]
> -    apparmor-bin-utils
> -    apparmor-parser
> -    apparmor-pam
> -    apparmor-profiles
> -    apparmor-kernel-patches
> -    apparmorRulesFromClosure
> -    ;
> +  inherit (libapparmor.passthru) apparmorRulesFromClosure;

`apparmorRulesFromClosure` is a function that builds apparmor rules.
It existed before, see https://github.com/NixOS/nixpkgs/blob/b024ced1aac25639f8ca8fdfc2f8c4fbd66c48ef/pkgs/os-specific/linux/apparmor/default.nix#L392-L422, which makes renaming it an operation that breaks user setups.

Because it is not a derivation, it can't be in `pkgs/by-name`. Putting it in `libapparmor.passthru` is a compromise for now and subject to change, but i'd like to not break existing setups if i can help it.
