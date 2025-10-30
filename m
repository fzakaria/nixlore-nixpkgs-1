From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jdk24: openjdk-24.0.1+9 build failure on java.lang.IllegalArgumentException duplicate element jdk.jsobject
Date: Thu, 30 Oct 2025 23:19:24 +0000
Message-ID: <412283.c3470682106@nixpkgs.nixlore.dev>
In-Reply-To: <412283@nixpkgs.nixlore.dev>
References: <412283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412283#issuecomment-3470682106
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem with Java 25.

> With this workaround, JDK24 compiles correctly with JFX support.

`nixpkgs-lint-community` suggested to me when I tried your code:
```
Advice: build time tool in buildInputs
   ╭─[REDACTED.nix:8:50]
   │
 8 │     buildInputs = previous.buildInputs ++ [ pkgs.makeWrapper ];
   │                                           ──────────┬─┬───────
   │                                                     ╰─────────── part of this list
   │                                                       │
   │                                                       ╰───────── move this from buildInputs to nativeBuildInputs
───╯
```

The following configuration (for Java 25 instead of 24) builds for me and does not show linter warnings:
```nix
{ pkgs, lib, ... }:
let
  # https://wiki.nixos.org/wiki/Java#JavaFX_and_Webkit_support
  #jdk25WithJFX = pkgs.jdk25.override { enableJavaFX = true; };
  # https://github.com/NixOS/nixpkgs/issues/412283#issuecomment-3325887652
  jdk25WithJFX = pkgs.jdk25.overrideAttrs (previous: {
    enableJavaFX = true;
    nativeBuildInputs = previous.nativeBuildInputs ++ [ pkgs.makeWrapper ];
    postFixup = ''
      wrapProgram $out/bin/java \
        --add-flags "--upgrade-module-path ${lib.getLib pkgs.openjfx25}/lib"
      wrapProgram $out/bin/javac \
        --add-flags "--upgrade-module-path ${lib.getLib pkgs.openjfx25}/lib"
    '';
  });
in
{
  programs = {
    java = {
      enable = true;
      package = jdk25WithJFX;
    };
  };
}
```

**Update**: The resulting build does not appear to work: `java --list-modules` contains no `javafx.*` modules.
