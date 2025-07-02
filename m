From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jetbrains: 2025.1.1 -> 2025.1.5
Date: Wed, 02 Jul 2025 18:42:24 +0000
Message-ID: <419026.rc2180754568@nixpkgs.nixlore.dev>
In-Reply-To: <419026.patch.d535e2846743@nixpkgs.nixlore.dev>
References: <419026@nixpkgs.nixlore.dev> <419026.patch.d535e2846743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419026#discussion_r2180754568
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -155,6 +155,18 @@ let
> [...]
> +      $out/*/bin/*/linux/*/lib/python3.8/lib-dynload/* \
> +      $out/*/plugins/*/bin/*/linux/*/lib/liblldb.so \
> +      $out/*/plugins/*/bin/*/linux/*/lib/python3.8/lib-dynload/* |
> +    xargs patchelf \
> +      --replace-needed libssl.so.10 libssl.so \
> +      --replace-needed libcrypto.so.10 libcrypto.so \
> +      --replace-needed libcrypt.so.1 libcrypt.so \
> +      ${lib.optionalString stdenv.hostPlatform.isAarch64 "--replace-needed libxml2.so.2 libxml2.so"}

Should this apply to all aarch platforms?

```suggestion
      ${lib.optionalString stdenv.hostPlatform.isAarch "--replace-needed libxml2.so.2 libxml2.so"}
```

Or are we confident this is only needed on 64bit platforms?
