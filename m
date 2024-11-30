From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maven.buildMavenPackage: support finalAttrs and overrideAttrs
Date: Sat, 30 Nov 2024 12:13:38 +0000
Message-ID: <359573.rc1864235744@nixpkgs.nixlore.dev>
In-Reply-To: <359573.patch.273061fbc277@nixpkgs.nixlore.dev>
References: <359573@nixpkgs.nixlore.dev> <359573.patch.273061fbc277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359573#discussion_r1864235744
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maven/build-maven-package.nix b/pkgs/by-name/ma/maven/build-maven-package.nix
> @@ -1,105 +1,116 @@
> [...]
> -
> -    nativeBuildInputs = [
> +argsOrFn:
> +
> +stdenv.mkDerivation (
> +  finalAttrs:
> +  let
> +    args = if lib.isFunction argsOrFn then argsOrFn finalAttrs else argsOrFn;

Nit

```suggestion
    args = lib.toFunction argsOrFn finalAttrs;
```
