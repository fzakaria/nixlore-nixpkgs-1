From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Tue, 26 Mar 2024 20:58:01 +0000
Message-ID: <284010.c2021461249@nixpkgs.nixlore.dev>
In-Reply-To: <284010@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#issuecomment-2021461249
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
  postInstall = ''
    mv $out/bin/Zed $out/bin/zed-stable
    ln -s $out/bin/zed-stable $out/bin/zed
    install -D ${src}/crates/zed/resources/app-icon@2x.png $out/share/icons/hicolor/1024x1024@2x/apps/Zed.png
    install -D ${src}/crates/zed/resources/app-icon.png $out/share/icons/hicolor/512x512/apps/Zed.png
    cp -r ${
      makeDesktopItem {
        name = "dev.zed.Zed";
        exec = "zed-stable %F";
        tryExec = "zed-stable";
        icon = "Zed";
        comment = meta.description;
        desktopName = "Zed";
        genericName = "Text Editor";
        startupWMClass = "dev.zed.Zed";
        categories = [ "Utility" "TextEditor" "Development" ];
        keywords = ["Text" "Editor"];
        terminal = false;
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
    chmod 0555 $out/share/applications/*.desktop
  '';
```

There we go.
