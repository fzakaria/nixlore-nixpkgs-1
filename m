From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mkdocs-awesome-pages-plugin
Date: Tue, 23 Jul 2024 18:17:18 +0000
Message-ID: <329191.c2245939993@nixpkgs.nixlore.dev>
In-Reply-To: <329191@nixpkgs.nixlore.dev>
References: <329191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329191#issuecomment-2245939993
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not about the plugins versions, but about the mkdocs version used. If you want to build the plugin with an older mkdocs while using a current nixpkgs, you could do something like the following:

```nix
{ pkgs ? import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz") {} }: let
  version = "1.5.3";

  python = pkgs.python3.override {
    packageOverrides = self: super: {
      mkdocs = super.mkdocs.overridePythonAttrs (attrs: {
        inherit version;
        src = pkgs.fetchFromGitHub {
          owner = "mkdocs";
          repo = "mkdocs";
          rev = "refs/tags/${version}";
          hash = "sha256-axH4AeL+osxoUIVJbW6YjiTfUr6TAXMB4raZ3oO0fyw=";
        };
      });
      mkdocs-awesome-pages-plugin = super.mkdocs-awesome-pages-plugin.override {
        mkdocs = self.mkdocs;
      };
    };
  };
in {
  inherit (python.pkgs) mkdocs mkdocs-awesome-pages-plugin;
}
```
