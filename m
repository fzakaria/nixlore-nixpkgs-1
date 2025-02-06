From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.lunar-calendar: fix usability
Date: Thu, 06 Feb 2025 21:31:47 +0000
Message-ID: <352896.rc1945493751@nixpkgs.nixlore.dev>
In-Reply-To: <352896.patch.f27475e3ed16@nixpkgs.nixlore.dev>
References: <352896@nixpkgs.nixlore.dev> <352896.patch.f27475e3ed16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352896#discussion_r1945493751
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
> @@ -113,6 +116,35 @@ super: lib.trivial.pipe super [
>      ];
>    }))
>  
> +  (patchExtension "lunarcal@ailin.nemui" (old: let
> +    chinese-calendar = stdenv.mkDerivation rec {

```suggestion
    chinese-calendar = stdenvNoCC.mkDerivation (finalAttrs: {
```
