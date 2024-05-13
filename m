From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jailer: init at 16.1.4
Date: Mon, 13 May 2024 16:55:58 +0000
Message-ID: <311371.rc1598777918@nixpkgs.nixlore.dev>
In-Reply-To: <311371.patch.da485837092c@nixpkgs.nixlore.dev>
References: <311371@nixpkgs.nixlore.dev> <311371.patch.da485837092c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311371#discussion_r1598777918
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jailer/package.nix b/pkgs/by-name/ja/jailer/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  stdenv,
> +  wrapGAppsHook4,
> +  ant,
> +  jdk,
> +  jre,
> +  stripJavaArchivesHook,
> +}:
> +stdenv.mkDerivation rec {

[Use `finalAttrs` instead of `rec`](https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes)
```suggestion
stdenv.mkDerivation (finalAttrs: {
```
