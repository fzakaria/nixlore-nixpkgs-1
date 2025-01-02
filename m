From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gimpPlugins.bimp: fix gcc-14 build; gimpPlugins.gap: drop; gimpPlugins.gimplensfun: fix clang build
Date: Thu, 02 Jan 2025 05:40:11 +0000
Message-ID: <369822.rc1900554621@nixpkgs.nixlore.dev>
In-Reply-To: <369822.rc1900553481@nixpkgs.nixlore.dev>
References: <369822@nixpkgs.nixlore.dev> <369822.rc1900553481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369822#discussion_r1900554621
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
> @@ -387,7 +326,6 @@ lib.makeScope pkgs.newScope (
>  
>          license = lib.licenses.gpl3Plus;
>          maintainers = [ ];
> -        platforms = lib.platforms.gnu ++ lib.platforms.linux;

On the other hand, if support for one of platforms supported by  `gimp-with-plugins` was missing from a plugin, `gimp-with-plugins` would be broken on that platform. And plug-in definitely cannot support more platforms since it depends on GIMP itself. So `meta.platforms` is actually pointless.
