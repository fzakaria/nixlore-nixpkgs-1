From: "Kiyotoko" <Kiyotoko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JavaFX can not find glassgtk3
Date: Thu, 03 Apr 2025 09:25:40 +0000
Message-ID: <338165.c2775055054@nixpkgs.nixlore.dev>
In-Reply-To: <338165@nixpkgs.nixlore.dev>
References: <338165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338165#issuecomment-2775055054
X-GitHub-Login: Kiyotoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, I forgot to comment I managed to fix this by doing the following in my devshell:
> 
> ```nix
> {pkgs, ...}:
> pkgs.mkShell {
>   buildInputs = with pkgs; [
>     javaPackages.openjfx21
>     libglibutil
>     xorg.libXxf86vm
>     glibc
>     glib
>     gsettings-desktop-schemas
>     (pkgs.jdk21.override {enableJavaFX = true;})
>   ];
>   GSETTINGS_SCHEMA_DIR = "${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}/glib-2.0/schemas";
> }
> ```

Thanks for sharing your solution!
