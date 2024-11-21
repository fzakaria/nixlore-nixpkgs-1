From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hyprland: adds programs.hyprland.withUWSM option
Date: Thu, 21 Nov 2024 05:53:27 +0000
Message-ID: <355959.rc1851400799@nixpkgs.nixlore.dev>
In-Reply-To: <355959.patch.04f223946ce6@nixpkgs.nixlore.dev>
References: <355959@nixpkgs.nixlore.dev> <355959.patch.04f223946ce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355959#discussion_r1851400799
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
> @@ -85,6 +96,22 @@ in
> [...]
> +      (lib.mkIf (cfg.withUWSM) {
> +        programs.uwsm.enable = true;
> +        # Configure UWSM to launch Hyprland from a display manager like SDDM
> +        programs.uwsm.waylandCompositors = {
> +          hyprland = {
> +            prettyName = "Hyprland";
> +            comment = "Hyprland compositor managed by UWSM";
> +            binPath = "/run/current-system/sw/bin/Hyprland";

I'm a bit late but I don't think this is what we want. We want 

```Suggestion
            binPath = lib.getExe config.programs.hyprland.package;
```

because we want the desktop-manager to be built from the same revision as the compositor. For instance, GDM crashes if there's a mesa version mismatch and the same probably goes for a glibc mismatch.

The problem here is that `desktop-manager.service` does not restart upon NixOS activation (as to not kill your session) and is therefore constant. The global bin is a moving target however which makes a mismatch possible.

(The desktop sessions (sessionPackages) are hard-coded into the `display-manager.service` via env var which only changes when the service is restarted rather than from a systemd-wide share directory, so store paths also remain constant.)
