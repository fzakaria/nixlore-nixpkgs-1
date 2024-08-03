From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] get-graphql-schema: remove usage of mkYarnPackage
Date: Sat, 03 Aug 2024 19:06:58 +0000
Message-ID: <331912.rc1702862562@nixpkgs.nixlore.dev>
In-Reply-To: <331912.patch.b812646b7977@nixpkgs.nixlore.dev>
References: <331912@nixpkgs.nixlore.dev> <331912.patch.b812646b7977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331912#discussion_r1702862562
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/get-graphql-schema/package.nix b/pkgs/by-name/ge/get-graphql-schema/package.nix
> @@ -1,10 +1,14 @@
> [...]
> -  nodejs_22
> -}: mkYarnPackage rec {
> +  nodejs,
> +  yarnConfigHook,
> +  yarnBuildHook,
> +  npmHooks,
> +}:
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
