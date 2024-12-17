From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postfixadmin: 3.3.13 -> 3.3.15
Date: Tue, 17 Dec 2024 22:40:58 +0000
Message-ID: <362517.rc1889325508@nixpkgs.nixlore.dev>
In-Reply-To: <362517.patch.622033733c68@nixpkgs.nixlore.dev>
References: <362517@nixpkgs.nixlore.dev> <362517.patch.622033733c68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362517#discussion_r1889325508
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postfixadmin/package.nix b/pkgs/by-name/po/postfixadmin/package.nix
> @@ -1,30 +1,48 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  fetchpatch2,
> +  nixosTests,
>  
> -stdenv.mkDerivation rec {
> +  configLocalPath ? "/etc/postfixadmin/config.local.php",
> +  templatesCachePath ? "/var/cache/postfixadmin/templates_c",

Why do we need those options? they are unused currently in the module and I doubt that we really need them.
