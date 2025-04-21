From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apparmor: 4.0.3 -> 4.1.0, rewrite
Date: Mon, 21 Apr 2025 10:41:52 +0000
Message-ID: <400430.rc2052247659@nixpkgs.nixlore.dev>
In-Reply-To: <400430.patch.eba90bba6633@nixpkgs.nixlore.dev>
References: <400430@nixpkgs.nixlore.dev> <400430.patch.eba90bba6633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400430#discussion_r2052247659
X-GitHub-Login: marcin-serwin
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

Any reason why this isn't a separate package like the rest?

Also, it should probably follow snake-case naming convention.
