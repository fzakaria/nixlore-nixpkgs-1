From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/no-x-libs: fix some gst plugins
Date: Sun, 26 May 2024 19:16:05 +0000
Message-ID: <314428.rc1615312898@nixpkgs.nixlore.dev>
In-Reply-To: <314428.patch.db66127c5ba6@nixpkgs.nixlore.dev>
References: <314428@nixpkgs.nixlore.dev> <314428.patch.db66127c5ba6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314428#discussion_r1615312898
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/no-x-libs.nix b/nixos/modules/config/no-x-libs.nix
> @@ -46,8 +46,9 @@ with lib;
>        graphviz = super.graphviz-nox;
>        gst_all_1 = super.gst_all_1 // {
>          gst-plugins-bad = super.gst_all_1.gst-plugins-bad.override { guiSupport = false; };
> -        gst-plugins-base = super.gst_all_1.gst-plugins-base.override { enableWayland = false; enableX11 = false; };
> +        gst-plugins-base = super.gst_all_1.gst-plugins-base.override { enableGl = false; enableWayland = false; enableX11 = false; };
>          gst-plugins-good = super.gst_all_1.gst-plugins-good.override { enableWayland = false; enableX11 = false; gtkSupport = false; qt5Support = false; qt6Support = false; };
> +        gst-plugins-rs = super.gst_all_1.gst-plugins-rs.override { withGtkPlugins = false; };

Nitpick, but `gst-plugins-good` has a "feature" called `gtkSupport`, but the new feature for `gst-plugin-rs` calls it `withGtkPlugins`.
