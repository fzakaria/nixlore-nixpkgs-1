From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mobile-broadband-provider-info: 20230416 -> 20240407
Date: Sat, 25 May 2024 18:40:09 +0000
Message-ID: <309371.rc1614803850@nixpkgs.nixlore.dev>
In-Reply-To: <309371.rc1614793982@nixpkgs.nixlore.dev>
References: <309371@nixpkgs.nixlore.dev> <309371.rc1614793982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309371#discussion_r1614803850
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/mobile-broadband-provider-info/default.nix b/pkgs/data/misc/mobile-broadband-provider-info/default.nix
> @@ -1,17 +1,29 @@
> [...]
>    nativeBuildInputs = [
> -    # fixes configure: error: xsltproc not found
> -    libxslt
> +    libxslt # for xsltproc
> +    libxml2 # for xmllint
> +    meson
> +    ninja
> +    pkg-config

Good point! Dropped as:

```diff
--- a/pkgs/data/misc/mobile-broadband-provider-info/default.nix
+++ b/pkgs/data/misc/mobile-broadband-provider-info/default.nix
@@ -23,7 +23,6 @@ stdenv.mkDerivation rec {
     libxml2 # for xmllint
     meson
     ninja
-    pkg-config
   ];

   passthru = {
```

Still builds.
