From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.lunar-calendar: fix usability
Date: Fri, 07 Feb 2025 21:24:55 +0000
Message-ID: <352896.rc1947215826@nixpkgs.nixlore.dev>
In-Reply-To: <352896.rc1946231922@nixpkgs.nixlore.dev>
References: <352896@nixpkgs.nixlore.dev> <352896.rc1946231922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352896#discussion_r1947215826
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

This extension was rejected when the author tried to bundle the dependency within the extension. I don't know more about how the situation ended up like this. On GNOME extensions guidelines, it is mentioned that it is okay if the extension installs the dependency via npm or alike after explicit user action. I think it may be a good thing to remind the upstream author of this.

About the source codes, the codes can still be inspected (both the external dependency and the extension itself) for security problems. It still sucks that there is no source code repo though.
