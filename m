From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprlandPlugins: init upstream hyprland-plugins at 0.41.1, hy3: 0.41.0 -> 0.41.1
Date: Sat, 22 Jun 2024 18:45:25 +0000
Message-ID: <321575.rc1649768578@nixpkgs.nixlore.dev>
In-Reply-To: <321575.patch.cf7b89e9a670@nixpkgs.nixlore.dev>
References: <321575@nixpkgs.nixlore.dev> <321575.patch.cf7b89e9a670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321575#discussion_r1649768578
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprland-plugins.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprland-plugins.nix
> @@ -0,0 +1,49 @@
> [...]
> +              repo = "hyprland-plugins";
> +              rev = "d92d9d6cd93b731143119cbcab54dcc7a0481131";
> +              hash = "sha256-Bw3JRBUZg2kmDwxa/UHvD//gGcNjbftTj2MSeLvx1q8=";
> +            };
> +          in
> +          mkHyprlandPlugin hyprland {
> +            pluginName = name;
> +            inherit (hyprland) version;

So this inherits Hyprland version, if Hyprland is updated to 0.42 for example, it would rebuild the package and "label" the plugins as 0.42, even without actually updating the hyprland-plugins?

Instead of this, properly tagging upstream plugin releases would be nice. If that can not be arranged, it should use the unstable versioning scheme.
