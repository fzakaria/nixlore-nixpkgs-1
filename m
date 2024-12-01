From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Sun, 01 Dec 2024 14:00:28 +0000
Message-ID: <354543.c2509782631@nixpkgs.nixlore.dev>
In-Reply-To: <354543@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#issuecomment-2509782631
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar I assume you haven't tested this.

The following
```nix
  fonts.packages = builtins.attrValues pkgs.nerd-fonts;
```
results in this error
```nix
error: A definition for option `fonts.packages."[definition 2-entry 54]"' is not of type `path'. Definition values:
       - In `/nix/store/8821bqkdjgw1k6kq4gqsrgnpm2m346hl-source/configuration.nix': <function, args: {fetchurl, lib, stdenvNoCC}>
```
I noticed that you used `environment.systemPackages` instead of `fonts.packages`, does that actually work / is that the recommended way to install fonts now?
