From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libpq: init at 17.2
Date: Sun, 19 Jan 2025 14:55:54 +0000
Message-ID: <359659.rc1921572902@nixpkgs.nixlore.dev>
In-Reply-To: <359659.rc1884168366@nixpkgs.nixlore.dev>
References: <359659@nixpkgs.nixlore.dev> <359659.rc1884168366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359659#discussion_r1921572902
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ps/psqlodbc/package.nix b/pkgs/by-name/ps/psqlodbc/package.nix
> @@ -7,27 +7,35 @@ assert lib.xor withLibiodbc withUnixODBC;
>  
>  stdenv.mkDerivation rec {
>    pname = "psqlodbc";
> -  version = "16.00.0000";
> +  version = "${builtins.replaceStrings ["_"] ["."] (lib.strings.removePrefix "REL-" src.rev)}";

(still have it on my list to look into that later, after merging)
