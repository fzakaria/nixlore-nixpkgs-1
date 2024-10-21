From: "AlienJust" <AlienJust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to run an empty Avalonia .NET app from source using `dotnet run`
Date: Mon, 21 Oct 2024 11:34:05 +0000
Message-ID: <350147.c2426418637@nixpkgs.nixlore.dev>
In-Reply-To: <350147@nixpkgs.nixlore.dev>
References: <350147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350147#issuecomment-2426418637
X-GitHub-Login: AlienJust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or if You don't use flakes, then create file **_shell.nix_**:
```
{ pkgs ? import <nixpkgs> {} }:

(pkgs.buildFHSEnv {
  name = "simple-x11-env";
  targetPkgs = pkgs: (with pkgs; [
    udev
    alsa-lib
    fontconfig
    glew
  ]) ++ (with pkgs.xorg; [
    # Avalonia UI
    libX11
    libICE
    libSM
    libXi
    libXcursor
    libXext
    libXrandr
  ]);
  multiPkgs = pkgs: (with pkgs; [
    udev
    alsa-lib
  ]);
  runScript = "bash";
}).env
```
then run `nix-shell shell.nix` before `dotnet-run`
