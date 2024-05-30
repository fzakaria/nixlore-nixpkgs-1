From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome-keyring: rewrite module and fix unlocking on GDM session login
Date: Thu, 30 May 2024 15:54:01 +0000
Message-ID: <315874.rc1621001960@nixpkgs.nixlore.dev>
In-Reply-To: <315874.rc1620946319@nixpkgs.nixlore.dev>
References: <315874@nixpkgs.nixlore.dev> <315874.rc1620946319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315874#discussion_r1621001960
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/gnome-keyring.nix b/nixos/modules/services/desktops/gnome/gnome-keyring.nix
> @@ -1,53 +1,52 @@
> [...]
> +      description = ''
> +        Whether to enable GNOME Keyring daemon, a service designed to
> +        take care of the user's security credentials,
> +        such as user names and passwords.
> +      '';
>      };
> -
> +    package = lib.mkPackageOption pkgs "gnome-keyring" { default = pkgs.gnome.gnome-keyring; };

Well, new users should not need to change packages under modules in the first place. If there is a bug, we should fix it in Nixpgks. And the mass rebuilds are not an issue with leaf packages like GNOME Keyring.

`gcr` contains two D-Bus services that were removed in [GCR 4](https://gitlab.gnome.org/GNOME/gcr/-/commit/f316c8919bfcbe2534271e9729084342db3cc9c6). AFAICT, it does not even make sense to install that on GNOME Shell, since it provides its own implementation.

Looks like `gcr` installation was introduced in 2d280840f844cad6c9478bc9107b02cff82b1c34 to provide fallback prompter for GNOME Keyring (well, it uses the prompter through `gcr` library). But that should probably go into its own module, as GNOME Keyring is [not the only software that expects this](https://codesearch.debian.net/search?q=org.gnome.keyring.SystemPrompter&literal=1).
