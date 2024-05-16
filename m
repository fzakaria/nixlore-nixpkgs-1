From: "leftl" <leftl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jellyfin-web-10.9.1
Date: Thu, 16 May 2024 01:09:24 +0000
Message-ID: <312048.c2113723957@nixpkgs.nixlore.dev>
In-Reply-To: <312048@nixpkgs.nixlore.dev>
References: <312048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312048#issuecomment-2113723957
X-GitHub-Login: leftl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm the failure only occurs on stable channel. No issues pointing to the unstable package:
```nix
{ config, pkgs, ... }:

let 
  unstable = import <nixos-unstable> { config.allowUnfree = true; };
in {
  services.jellyfin = {
    package = unstable.jellyfin;
    enable = true;
    user = "t";
    group = "users"; 
  };
...
```
