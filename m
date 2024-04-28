From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: fix broken debug mode and dependency build type overriding
Date: Sun, 28 Apr 2024 21:58:09 +0000
Message-ID: <299364.rc1582404356@nixpkgs.nixlore.dev>
In-Reply-To: <299364.patch.248b98ab3c5a@nixpkgs.nixlore.dev>
References: <299364@nixpkgs.nixlore.dev> <299364.patch.248b98ab3c5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299364#discussion_r1582404356
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -250,7 +245,7 @@ stdenv.mkDerivation rec {
>      "-framework GSS"
>    ]);
>  
> -  env.NIX_CFLAGS_COMPILE = "-DNIXPKGS_QT_PLUGIN_PREFIX=\"${qtPluginPrefix}\"";
> +  env.NIX_CFLAGS_COMPILE = "-DNIXPKGS_QT_PLUGIN_PREFIX=\"${qtPluginPrefix}\"${if debug then "" else " -DQT_NO_DEBUG"}";

```suggestion
  env.NIX_CFLAGS_COMPILE = "-DNIXPKGS_QT_PLUGIN_PREFIX=\"${qtPluginPrefix}\"${lib.optionalString (!debug) " -DQT_NO_DEBUG"}";
```
