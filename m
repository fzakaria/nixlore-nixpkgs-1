From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Sat, 23 Mar 2024 15:24:11 +0000
Message-ID: <284010.c2016524074@nixpkgs.nixlore.dev>
In-Reply-To: <284010@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#issuecomment-2016524074
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In lieu of the above I'd like to propose this (requires `makeDesktopItem` and `substituteAll` in the package parameters):

```nix
postInstall = ''
  mv $out/bin/Zed $out/bin/zed-stable
  ln -s $out/bin/zed-stable $out/bin/zed
  install -D ${src}/crates/zed/resources/app-icon@2x.png $out/share/icons/hicolor/1024x1024@2x/apps/Zed.png
  install -D ${src}/crates/zed/resources/app-icon.png $out/share/icons/hicolor/512x512/apps/Zed.png
  cp -r ${
    makeDesktopItem {
      name = "Zed";
      exec = "@out@/bin/zed-stable %F";
      tryExec = "zed-stable";
      icon = "Zed";
      comment = meta.description;
      desktopName = "Zed";
      genericName = "Text Editor";
      categories = [ "Utility" "TextEditor" "Development" ];
      keywords = ["Text" "Editor"];
      terminal = false;
      #startupWmClass = "???"; # TODO: Zed currently does not set one, but it's probably needed for windows to get the correct icon on Wayland
      type = "Application";
      mimeTypes = [
        "inode/directory"
        "text/plain"
        "text/x-makefile"
        "text/x-c++hdr"
        "text/x-c++src"
        "text/x-chdr"
        "text/x-csrc"
        "text/x-java"
        "text/x-moc"
        "text/x-pascal"
        "text/x-tcl"
        "text/x-tex"
        "application/x-shellscript"
        "text/x-c"
        "text/x-c++"
      ];
    }
  }/* $out
  substituteAllInPlace $out/share/applications/*
  chmod 0555 $out/share/applications/*.desktop
'';
```

This loosely mimics the `cargo-bundle`-based script upstream has tentatively set up for packaging and generates a `.desktop` entry that makes it show up in Plasma properly for me. I went with the same renames, but since the CLI currently does not work on Linux and `rustPlatform.buildRustPackage` does not have any way to pass `--package` to cargo, I decided to just symlink `zed` to the main binary for now.

The latest upstream git commit seems to work fine, so I imagine we could have a working Zed in Nixpkgs once 0.129.0 rolls around in two weeks.
