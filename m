From: "BastianAsmussen" <BastianAsmussen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-init: init at v1.3.0
Date: Tue, 03 Dec 2024 00:14:28 +0000
Message-ID: <356191.rc1866791331@nixpkgs.nixlore.dev>
In-Reply-To: <356191.rc1866623817@nixpkgs.nixlore.dev>
References: <356191@nixpkgs.nixlore.dev> <356191.rc1866623817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356191#discussion_r1866791331
X-GitHub-Login: BastianAsmussen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-init/package.nix b/pkgs/by-name/do/docker-init/package.nix
> @@ -0,0 +1,47 @@
> +{
> +  stdenv,
> +  fetchurl,
> +  zstd,
> +  lib,
> +}:
> +stdenv.mkDerivation rec {

I have a question though, unrelated. In this derivation we both have the `version` field and the `tag` field. Only the `tag` field needs to get updated. Couldn't it cause confusion if someone tried to say, manually update the version used by overriding the package and only changing `version` to something else? They wouldn't see any changes since `tag` actually takes care of that stuff. So my question is, should I change `tag` to `version` instead perhaps and just remove the human-readable version number?

Something like:
```diff
-version = "v1.30.0";
+version = "157355";
-tag = "157355";
```
