From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libpq: init at 17.2
Date: Fri, 13 Dec 2024 17:17:14 +0000
Message-ID: <359659.rc1884248212@nixpkgs.nixlore.dev>
In-Reply-To: <359659.rc1884168366@nixpkgs.nixlore.dev>
References: <359659@nixpkgs.nixlore.dev> <359659.rc1884168366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359659#discussion_r1884248212
X-GitHub-Login: philiptaron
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

The version with `rec` (as it is here) is actually less consternation-causing than the version with `finalAttrs`, since it's a "false sharing", only at Nix parse time rather than at derivation evaluation time. 

Maybe the right call is to make a function somewhere in `pkgs.pkgsLib` or something that accomplishes this, then let `nix-update-script` in on that game.

I don't block the PR on this feedback, btw, just to be clear.
