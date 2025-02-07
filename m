From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.lunar-calendar: fix usability
Date: Fri, 07 Feb 2025 21:10:39 +0000
Message-ID: <352896.rc1947199802@nixpkgs.nixlore.dev>
In-Reply-To: <352896.rc1946235776@nixpkgs.nixlore.dev>
References: <352896@nixpkgs.nixlore.dev> <352896.rc1946235776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352896#discussion_r1947199802
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
> @@ -110,6 +114,35 @@ super: lib.trivial.pipe super [
>      ];
>    }))
>  
> +  (patchExtension "lunarcal@ailin.nemui" (old: let
> +    chinese-calendar = stdenvNoCC.mkDerivation (finalAttrs: {
> +      pname = "chinese-calendar";
> +      version = "20240107";

I think it should be the version mentioned in the extension description text on extensions.gnome.org. It won't be updated unless that description text is updated.
