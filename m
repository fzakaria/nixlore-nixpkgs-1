From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angryoxide: init at 0.8.28
Date: Wed, 06 Nov 2024 20:34:44 +0000
Message-ID: <329021.rc1831676132@nixpkgs.nixlore.dev>
In-Reply-To: <329021.patch.5aa70730efad@nixpkgs.nixlore.dev>
References: <329021@nixpkgs.nixlore.dev> <329021.patch.5aa70730efad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329021#discussion_r1831676132
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angryoxide/package.nix b/pkgs/by-name/an/angryoxide/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +      libxkbcommon
> +      sqlite
> +      zlib
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      darwin.apple_sdk.frameworks.AppKit
> +    ]
> +    ++ lib.optionals stdenv.isLinux [

```suggestion
    ++ lib.optionals stdenv.hostPlatform.isDarwin [
      darwin.apple_sdk.frameworks.AppKit
    ]
    ++ lib.optionals stdenv.hostPlatform.isLinux [
```
