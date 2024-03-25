From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {wayfire, wayfire-plugins-extra}: 0.8.0 -> 0.8.1; wayfirePlugins.{focus-request,wayfire-shadows,wwp-switcher}: init
Date: Mon, 25 Mar 2024 15:18:28 +0000
Message-ID: <296824.rc1537772534@nixpkgs.nixlore.dev>
In-Reply-To: <296824.patch.54b435377ca6@nixpkgs.nixlore.dev>
References: <296824@nixpkgs.nixlore.dev> <296824.patch.54b435377ca6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296824#discussion_r1537772534
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/wayfire-plugins-extra.nix b/pkgs/applications/window-managers/wayfire/wayfire-plugins-extra.nix
> @@ -52,12 +38,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    (lib.mesonBool "enable_windecor" false)
> +    (lib.mesonBool "enable_wayfire_shadows" false)
> +    (lib.mesonBool "enable_focus_request" false)
> +  ];
> +
> +  env = {
> +    PKG_CONFIG_WAYFIRE_PLUGINDIR = "${placeholder "out"}/lib/wayfire";
> +    PKG_CONFIG_WAYFIRE_METADATADIR = "${placeholder "out"}/share/wayfire/metadata";

`PKG_CONFIG_WAYFIRE_PLUGINDIR` is probably not needed, it looks like this package simply uses `join_paths(get_option('libdir'), 'wayfire'))` as install dir (same for other plugins in this PR)

---

For `PKG_CONFIG_WAYFIRE_METADATADIR`, we probably can convince upstream to use [`pkgconfig_define`](https://mesonbuild.com/Reference-manual_returned_dep.html#depget_variable) to replace wayfire's prefix to this package's own prefix ([example](https://github.com/GNOME/tracker/blob/b2ca02afdbb64d0cb6c73a93dd87398cfc6761d2/meson.build#L305)), though TBH I am just too lazy to do this also so this is not a blocker :joy:
