From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: 127.0.6533.89 -> 127.0.6533.100, add darwin support
Date: Mon, 05 Aug 2024 07:52:49 +0000
Message-ID: <332229.rc1703690874@nixpkgs.nixlore.dev>
In-Reply-To: <332229.patch.9b47cd16eaba@nixpkgs.nixlore.dev>
References: <332229@nixpkgs.nixlore.dev> <332229.patch.9b47cd16eaba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332229#discussion_r1703690874
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
> @@ -159,116 +168,202 @@ let
> [...]
> +    ];
> +
> +    buildInputs = [
> +      adwaita-icon-theme
> +      glib
> +      gsettings-desktop-schemas
> +      gtk3
> +    ];

```suggestion
  buildInputs = [
    # needed for XDG_ICON_DIRS
    adwaita-icon-theme
    glib
    gtk3
    gtk4
    # needed for GSETTINGS_SCHEMAS_PATH
    gsettings-desktop-schemas
  ];
```

Please keep it the same as they were!
