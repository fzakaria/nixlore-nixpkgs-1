From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Fri, 15 Mar 2024 17:22:28 +0000
Message-ID: <287236.c2000114169@nixpkgs.nixlore.dev>
In-Reply-To: <287236@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#issuecomment-2000114169
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to evaluate on my machine...
```
       error: A definition for option `environment.systemPackages."[definition 27-entry 1]"' is not of type `package'. Definition values:
       - In `/nix/store/qzh54zpssd9xi1fxg9zdiqpfc892c5xa-source/nixos/modules/services/networking/netbird.nix': <function>
```
The config is the same:
```nix
 { config, pkgs, ... }:
 {
   services.netbird.enable = true; # for netbird service & CLI
   environment.systemPackages = [ pkgs.netbird-ui ]; # for GUI
 }
```
