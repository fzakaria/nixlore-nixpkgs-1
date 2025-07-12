From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackmagic-desktop-video: Add optional GUI and firmware components
Date: Sat, 12 Jul 2025 16:56:14 +0000
Message-ID: <424621.rc2202821672@nixpkgs.nixlore.dev>
In-Reply-To: <424621.patch.122c845450ad@nixpkgs.nixlore.dev>
References: <424621@nixpkgs.nixlore.dev> <424621.patch.122c845450ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424621#discussion_r2202821672
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blackmagic-desktop-video/package.nix b/pkgs/by-name/bl/blackmagic-desktop-video/package.nix
> @@ -8,17 +8,48 @@
> [...]
> +  desktopVideoGUI ? desktopVideoFull,
> +  dbus ? desktopVideoGUI,
> +  fontconfig ? desktopVideoGUI,
> +  freetype ? desktopVideoGUI,
> +  glib ? desktopVideoGUI,
> +  libICE ? desktopVideoGUI,
> +  libXrender ? desktopVideoGUI,
> +  qt5 ? desktopVideoGUI,

```suggestion
  # whether to include firmware update tool
  desktopVideoUpdater ? desktopVideoFull,
  libusb1,

  # whether to include gui applications as well
  desktopVideoGUI ? desktopVideoFull,
  dbus,
  fontconfig,
  freetype,
  glib,
  libICE,
  libXrender,
  qt5,
```

These are not needed, as nix expressions are evaluated lazily.
