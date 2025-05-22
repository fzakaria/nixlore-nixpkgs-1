From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zoom-us: allow to select xdg-desktop-portal packages
Date: Thu, 22 May 2025 07:45:10 +0000
Message-ID: <403064.rc2101875575@nixpkgs.nixlore.dev>
In-Reply-To: <403064.patch.1a5059ded6ac@nixpkgs.nixlore.dev>
References: <403064@nixpkgs.nixlore.dev> <403064.patch.1a5059ded6ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403064#discussion_r2101875575
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/zoom-us.nix b/nixos/modules/programs/zoom-us.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  config.environment.systemPackages = lib.mkIf config.programs.zoom-us.enable (
> +    lib.singleton (
> +      # The pattern here is to use the already-overridden value, or provide a default based on the
> +      # configuration elsewhere.
> +      config.programs.zoom-us.package.override (prev: {
> +        # Support pulseaudio if it's enabled on the system.
> +        pulseaudioSupport = prev.pulseaudioSupport or config.services.pulseaudio.enable;

Amazing!  I didn't believe it, but this construction indeed makes the settings from `config` serve as default values for `zoom-us.override`.
