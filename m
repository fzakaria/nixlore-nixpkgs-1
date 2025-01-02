From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gimpPlugins.bimp: fix gcc-14 build; gimpPlugins.gap: drop; gimpPlugins.gimplensfun: fix clang build
Date: Thu, 02 Jan 2025 05:36:51 +0000
Message-ID: <369822.rc1900553481@nixpkgs.nixlore.dev>
In-Reply-To: <369822.patch.517eb6898aaa@nixpkgs.nixlore.dev>
References: <369822@nixpkgs.nixlore.dev> <369822.patch.517eb6898aaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369822#discussion_r1900553481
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

I wonder if we still should have `meta.platforms`: https://nixos.org/manual/nixpkgs/stable/#var-meta-platforms
Though I see that others do not have that, and Hydra will still build it thanks to `gimp-with-plugins` depending on it.
