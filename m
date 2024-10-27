From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/hooks/xfce4-dev-tools: document hook
Date: Sun, 27 Oct 2024 09:18:24 +0000
Message-ID: <351512.rc1818019709@nixpkgs.nixlore.dev>
In-Reply-To: <351512.patch.1eeac533297e@nixpkgs.nixlore.dev>
References: <351512@nixpkgs.nixlore.dev> <351512.patch.1eeac533297e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351512#discussion_r1818019709
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/xfce4-dev-tools.section.md b/doc/hooks/xfce4-dev-tools.section.md
> @@ -0,0 +1,5 @@
> +# `xfce.xfce4-dev-tools` {#xfce4-dev-tools}
> +
> +This setup hook attempts to run `xdt-autogen` in `configurePhase`. This behavior can be disabled by setting `dontUseXdtAutogenPhase` to `true`.
> +
> +Additionally, it appends its `share/aclocal` path to [the Autoconf macro search path](https://www.gnu.org/software/automake/manual/html_node/Macro-Search-Path.html#Modifying-the-Macro-Search-Path_003a-_002d_002daclocal_002dpath_002fACLOCAL_005fPATH).

https://github.com/NixOS/nixpkgs/blob/c77dd94ccb8b3873505ef3d98dc9d3c6571f2d05/pkgs/desktops/xfce/core/xfce4-dev-tools/setup-hook.sh#L1-L5

Heh, I doubt if "envHooks" actually works [these days](https://github.com/NixOS/nixpkgs/commit/4d2b7638173afb4c0f0c12a43654bcff5c9500ab). :joy: ~~Though in any case I think I will try removing these lines [soon](https://github.com/bobby285271/nixpkgs/blob/upd/xfce-4.20/pkgs/desktops/xfce/core/xfce4-dev-tools/setup-hook.sh)~~ Splitted the changes to #351781
