From: "dannylin108" <dannylin108@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Branch `nixpkgs-25.05-darwin` use 25.11 version while build
Date: Mon, 26 May 2025 02:22:46 +0000
Message-ID: <409677.c2908330945@nixpkgs.nixlore.dev>
In-Reply-To: <409677@nixpkgs.nixlore.dev>
References: <409677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409677#issuecomment-2908330945
X-GitHub-Login: dannylin108
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same for nixos-25.05 branch:

```
trace: warning: You are using

  Home Manager version 25.05 and
  Nixpkgs version 25.11.

Using mismatched versions is likely to cause errors and unexpected
behavior. It is therefore highly recommended to use a release of Home
Manager that corresponds with your chosen release of Nixpkgs.

If you insist then you can disable this warning by adding

  home.enableNixpkgsReleaseCheck = false;

to your configuration.
```

home-manager in stand-alone mode with flake inputs:

```nix
inputs = {
    # Specify the source of Home Manager and Nixpkgs.
    nixpkgs.url = "nixpkgs"; # system-wide nixpkgs (defined in system flake, NixOS-25.05)

    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/release-25.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

  };

```

system flake:

```nix

inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.05";
  };
```
