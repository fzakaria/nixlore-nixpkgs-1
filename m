From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improve compare performance
Date: Tue, 28 Jan 2025 08:04:25 +0000
Message-ID: <377434.rc1931691663@nixpkgs.nixlore.dev>
In-Reply-To: <377434.patch.80e011146bf9@nixpkgs.nixlore.dev>
References: <377434@nixpkgs.nixlore.dev> <377434.patch.80e011146bf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377434#discussion_r1931691663
X-GitHub-Login: wolfgangwalther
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

We split here and then in maintainers.nix `enrichedAttrs` we concat again. I guess we can just move the split from here to there and save the concat?
