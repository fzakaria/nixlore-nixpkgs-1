From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Thu, 15 May 2025 06:49:48 +0000
Message-ID: <406825.rc2090411417@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2090167436@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2090167436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2090411417
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
> @@ -76,10 +76,14 @@ let
>    getAttrs =
>      dir:
>      let
> -      raw = builtins.readFile "${dir}/outpaths.json";
> +      # Sorry.
> +      raw = runCommand "outpaths.json" { } ''
> +        zcat ${dir}/outpaths.json.gz > $out
> +      '';

It seems to me that this is a direct consequence of changing to NARs, for which there was no justification, yet. Can this be done without NARs, the same way as before? Would this avoid introducing all the problems that are trying to be solved with IFD here?
