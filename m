From: "silverjam" <silverjam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `man install` reports corrupt index cache
Date: Mon, 08 Jun 2026 21:56:34 +0000
Message-ID: <287316.c4653896601@nixpkgs.nixlore.dev>
In-Reply-To: <287316@nixpkgs.nixlore.dev>
References: <287316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287316#issuecomment-4653896601
X-GitHub-Login: silverjam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both of these workarounds allow `man install` to work for me, this first one just prevents `npm` from being installed, which has obvious downsides:

```
    1 { config, pkgs, lib, ... }:
    2
    3 let
 +  4   nodejsNoNpm = pkgs.nodejs.override {
 +  5     enableNpm = false;
 +  6   };
    4
    5   tools = with pkgs; [
    6     age
    7     awscli2
      ...
   60     bun
   61     deno
   62     jdk25_headless
   63     maven
 - 64     nodejs
 - 65     nodejs.pkgs.pnpm
 + 67     nodejsNoNpm
 + 68     nodejsNoNpm.pkgs.pnpm
   66     pyenv
   67     rustup
   68     zig
   69   ];
      ...
```

Alternately, you can just remove the `install` man page that `npm` installs (but this requires a rebuild of the node package apparently):

```
    1 { config, pkgs, lib, ... }:
    2
    3 let
 -  4   nodejsNoNpm = pkgs.nodejs.override {
 -  5     enableNpm = false;
 -  6   };
 +  4   nodejsNoInstallMan = pkgs.nodejs.overrideAttrs (old: {
 +  5     postInstall = (old.postInstall or "") + ''
 +  6       rm -f $out/share/man/man5/install.5 $out/share/man/man5/install.5.gz
 +  7     '';
 +  8   });
    7
    8   tools = with pkgs; [
    9     age
   10     awscli2
      ...
   63     bun
   64     deno
   65     jdk25_headless
   66     maven
 - 67     nodejsNoNpm
 - 68     nodejsNoNpm.pkgs.pnpm
 + 69     nodejsNoInstallMan
 + 70     nodejsNoInstallMan.pkgs.pnpm
   69     pyenv
   70     rustup
   71     zig
   72   ];
      ...
```
