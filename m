From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apparmor: 4.0.3 -> 4.1.0, rewrite
Date: Mon, 21 Apr 2025 11:00:23 +0000
Message-ID: <400430.rc2052261957@nixpkgs.nixlore.dev>
In-Reply-To: <400430.rc2052247659@nixpkgs.nixlore.dev>
References: <400430@nixpkgs.nixlore.dev> <400430.rc2052247659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400430#discussion_r2052261957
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

Ah, I misunderstood that.
