From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: Add capability support
Date: Fri, 10 May 2024 18:21:20 +0000
Message-ID: <309906.rc1597075861@nixpkgs.nixlore.dev>
In-Reply-To: <309906.patch.a1f42aea47e4@nixpkgs.nixlore.dev>
References: <309906@nixpkgs.nixlore.dev> <309906.patch.a1f42aea47e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309906#discussion_r1597075861
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -266,7 +273,113 @@ let
>      exec "''${cmd[@]}"
>    '';
>  
> -  bin = writeShellScript "${name}-bwrap" (bwrapCmd { initArgs = ''"$@"''; });
> +  binBwrap = writeShellScript "${name}-bwrap" (bwrapCmd { initArgs = ''"$@"''; });
> +  binSetRUID = if needsSetRUID then stdenv.mkDerivation {
> +    name = "${name}-bwrap-setruid";
> +    buildInputs = [ gcc glibc ];

stdenv should provide both of these
