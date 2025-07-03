From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jetbrains: 2025.1.1 -> 2025.1.5
Date: Thu, 03 Jul 2025 23:31:07 +0000
Message-ID: <419026.rc2183929707@nixpkgs.nixlore.dev>
In-Reply-To: <419026.rc2180754568@nixpkgs.nixlore.dev>
References: <419026@nixpkgs.nixlore.dev> <419026.rc2180754568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419026#discussion_r2183929707
X-GitHub-Login: ners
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

We only support aarch64:
```
$ jq keys < pkgs/applications/editors/jetbrains/bin/versions.json
[
  "aarch64-darwin",
  "aarch64-linux",
  "x86_64-darwin",
  "x86_64-linux"
]
```
However I went with your suggestion, no reason for the code to not be more general. :slightly_smiling_face:
