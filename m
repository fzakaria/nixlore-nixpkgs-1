From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulkan mod doesn't work in Prismlauncher on AMD due to not finding vulkan-loader
Date: Sat, 13 Apr 2024 18:24:41 +0000
Message-ID: <303765.c2053724004@nixpkgs.nixlore.dev>
In-Reply-To: <303765@nixpkgs.nixlore.dev>
References: <303765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303765#issuecomment-2053724004
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mod loads for me with the following

```nix
{ pkgs, ... }:

{
    environment.systemPackages = with pkgs; [
        (prismlauncher.override { additionalLibs = [ vulkan-loader ]; })
    ];
}
```
