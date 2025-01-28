From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improve compare performance
Date: Tue, 28 Jan 2025 16:05:46 +0000
Message-ID: <377434.rc1932450449@nixpkgs.nixlore.dev>
In-Reply-To: <377434.rc1931691663@nixpkgs.nixlore.dev>
References: <377434@nixpkgs.nixlore.dev> <377434.rc1931691663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377434#discussion_r1932450449
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
> @@ -110,7 +109,9 @@ let
>      );
>  
>    maintainers = import ./maintainers.nix {
> -    changedattrs = lib.unique (map (a: a.packagePath) rebuildsPackagePlatformAttrs);
> +    changedattrs = lib.mapAttrsToList (name: _: lib.splitString "." name) (

Nice, done!
