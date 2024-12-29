From: "dibenzepin" <dibenzepin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-extension-manager: 0.5.1 -> 0.6.0
Date: Sun, 29 Dec 2024 13:01:38 +0000
Message-ID: <369069.c2564717939@nixpkgs.nixlore.dev>
In-Reply-To: <369069@nixpkgs.nixlore.dev>
References: <369069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369069#issuecomment-2564717939
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you need an overlay before it gets merged, this works for me:

```nix
  nixpkgs.overlays = [
    (final: prev: {
      # until #369069 gets merged: https://nixpk.gs/pr-tracker.html?pr=369069
      gnome-extension-manager = prev.gnome-extension-manager.overrideAttrs (old: {
        src = prev.fetchFromGitHub {
          owner = "mjakeman";
          repo = "extension-manager";
          rev = "v0.6.0";
          hash = "sha256-AotIzFCx4k7XLdk+2eFyJgrG97KC1wChnSlpLdk90gE=";
        };
        patches = [];
        buildInputs = with prev; [
          blueprint-compiler
          gtk4
          json-glib
          libadwaita
          libsoup_3
          libbacktrace
          libxml2
        ];
      });
    })
  ];
```
