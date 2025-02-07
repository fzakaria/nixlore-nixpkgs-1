From: "dev-sfuentes" <dev-sfuentes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webkitgtk_4_1: incorrect rendering
Date: Fri, 07 Feb 2025 13:50:14 +0000
Message-ID: <367378.c2643001121@nixpkgs.nixlore.dev>
In-Reply-To: <367378@nixpkgs.nixlore.dev>
References: <367378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367378#issuecomment-2643001121
X-GitHub-Login: dev-sfuentes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to bother, could you provide an example of a shell.nix for Tauri? I have the same issue like the discourse.nixos.org post where images and icons are not displayed, and tried adding glib-networking and wrapGAppsHook4, but probably I am not using it correctly. Also added rustc because is needed even though the Tauri prerrequisites doesn't indicate that

Here is my shell.nix
```
let
  pkgs = import <nixpkgs> {};
in
  pkgs.mkShell {
    nativeBuildInputs = with pkgs; [
      pkg-config
      gobject-introspection
      cargo
      cargo-tauri
      nodejs

      wrapGAppsHook4
    ];

    buildInputs = with pkgs; [
      at-spi2-atk
      atkmm
      cairo
      gdk-pixbuf
      glib
      gtk3
      harfbuzz
      librsvg
      libsoup_3
      pango
      webkitgtk_4_1
      openssl

      rustc
      glib-networking
    ];
}
```
