From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switcheroo-control: fix gobject introspection error
Date: Mon, 02 Jun 2025 10:45:55 +0000
Message-ID: <375411.c2929996111@nixpkgs.nixlore.dev>
In-Reply-To: <375411@nixpkgs.nixlore.dev>
References: <375411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375411#issuecomment-2929996111
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works for me @vasi:
```nix
{ pkgs, ... }:
{
  services.switcherooControl = {
    enable = true;
    package = pkgs.switcheroo-control.overrideAttrs (oldAttrs: {
      nativeBuildInputs = (oldAttrs.nativeBuildInputs or [ ]) ++ [
        pkgs.wrapGAppsNoGuiHook
      ];
    });
  };
}
```
Think the best course is to resolve the comments and merge.
