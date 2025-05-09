From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwl: init module
Date: Fri, 09 May 2025 10:10:15 +0000
Message-ID: <403978.rc2081374318@nixpkgs.nixlore.dev>
In-Reply-To: <403978.rc2081362767@nixpkgs.nixlore.dev>
References: <403978@nixpkgs.nixlore.dev> <403978.rc2081362767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403978#discussion_r2081374318
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/dwl.nix b/nixos/modules/programs/wayland/dwl.nix
> @@ -0,0 +1,102 @@
> [...]
> +        #!${pkgs.runtimeShell}
> +        # Import environment variables
> +        ${cfg.extraSessionCommands}
> +        # Setup systemd user environment
> +        systemctl --user import-environment DISPLAY WAYLAND_DISPLAY
> +        systemctl --user start dwl-session.target
> +        # Start dwl
> +        exec ${cfg.package}/bin/dwl

`getExe'` is the preferred way to get the path of a program of a derivation, because it contains some fail-same compare to a plain path that might be pointing to nowhere. `GetExe` will base itself to the `meta.mainProgram` (so binary name constraint is loosen)
