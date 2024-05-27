From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hyprlock, nixos/hypridle: init module
Date: Mon, 27 May 2024 09:21:15 +0000
Message-ID: <315040.rc1615764534@nixpkgs.nixlore.dev>
In-Reply-To: <315040.patch.353aa124467c@nixpkgs.nixlore.dev>
References: <315040@nixpkgs.nixlore.dev> <315040.patch.353aa124467c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315040#discussion_r1615764534
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/hyprlock.nix b/nixos/modules/programs/wayland/hyprlock.nix
> @@ -0,0 +1,32 @@
> [...]
> +    ];
> +
> +    # Hyprlock needs Hypridle systemd service to be running to detect idle time
> +    systemd.user.services.hypridle = {
> +      description = "Hypridle as systemd service, needed for Hyprlock";
> +      wantedBy = [ "graphical-session.target" ];
> +      partOf = [ "graphical-session.target" ];
> +      script = "${cfg.hypridlePackage}/bin/hypridle";

```suggestion
      script = lib.getExe cfg.hypridlePackage;
```
