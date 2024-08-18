From: "Guekka" <Guekka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add xdg-desktop-portal-termfilechooser and associated module
Date: Sun, 18 Aug 2024 21:30:59 +0000
Message-ID: <277531.rc1721064063@nixpkgs.nixlore.dev>
In-Reply-To: <277531.rc1656542562@nixpkgs.nixlore.dev>
References: <277531@nixpkgs.nixlore.dev> <277531.rc1656542562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277531#discussion_r1721064063
X-GitHub-Login: Guekka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    })
> +  ];
> +
> +  postPatch = ''
> +    # Allow using ranger out of the box without any configuration.
> +    substituteInPlace src/core/config.c \
> +      --replace-fail '"/usr/share/xdg-desktop-portal-termfilechooser/ranger-wrapper.sh"' '"${placeholder "out"}/share/xdg-desktop-portal-termfilechooser/ranger-wrapper.sh"'
> +

@soispha I have written a module. Example usage:
```nix
  imports = [inputs.xdp-termfilepickers.nixosModules.default];

  services.xdg-desktop-portal-termfilepickers = let
    termfilepickers = inputs.xdp-termfilepickers.packages.${pkgs.system}.default;
  in {
    enable = true;
    package = termfilepickers;
    desktopEnvironments = ["hyprland"];
    config = {
      save_file_script_path = "${termfilepickers}/share/wrappers/yazi-save-file.nu";
      open_file_script_path = "${termfilepickers}/share/wrappers/yazi-open-file.nu";
      save_files_script_path = "${termfilepickers}/share/wrappers/yazi-save-file.nu";
      terminal_command = lib.getExe pkgs.kitty;
    };
  };
```

I think this project needs some beta testing before inclusion

For further discussion, please use the discussion tab on the project repo to avoid spamming watchers
