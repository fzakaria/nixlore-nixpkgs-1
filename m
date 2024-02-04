From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffuse: fix missing icons and use absolute path to macos bundle in the diffuse CLI wrapper for macos
Date: Sun, 04 Feb 2024 16:05:29 +0000
Message-ID: <285617.rc1477350043@nixpkgs.nixlore.dev>
In-Reply-To: <285617.patch.b279badb1cea@nixpkgs.nixlore.dev>
References: <285617@nixpkgs.nixlore.dev> <285617.patch.b279badb1cea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285617#discussion_r1477350043
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/diffuse/default.nix b/pkgs/applications/misc/diffuse/default.nix
> @@ -57,6 +58,8 @@ python3.pkgs.buildPythonApplication rec {
>    # to avoid running gtk-update-icon-cache, update-desktop-database and glib-compile-schemas
>    DESTDIR = "/";
>  
> +  makeWrapperArgs = "--prefix XDG_DATA_DIRS : ${hicolor-icon-theme}/share";

```suggestion
  makeWrapperArgs = [
    "--prefix XDG_DATA_DIRS : ${hicolor-icon-theme}/share"
  ];
```
