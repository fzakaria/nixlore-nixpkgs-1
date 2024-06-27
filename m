From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] globalprotect-openconnect: add core logic and packages for 2.x releases
Date: Thu, 27 Jun 2024 17:22:26 +0000
Message-ID: <316526.c2195264680@nixpkgs.nixlore.dev>
In-Reply-To: <316526@nixpkgs.nixlore.dev>
References: <316526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316526#issuecomment-2195264680
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a couple techniques for this depending on my use case (quick testing, long term use, etc.).

For your use case, I would recommend the following.

1. Download the related Nix files.
2. Use `callPackage` in your `environment.systemPackages` or however you choose to install packages

As an example, this is something I hacked up under my `~/.config/nixpkgs/overlays/config.nix` (I do not like installing everything as a system package).

```
      (callPackage ~/Documents/nixos/nixpkgs/pkgs/tools/networking/globalprotect-openconnect/gpclient { gpauth = (callPackage ~/Documents/nixos/nixpkgs/pkgs/tools/networking/globalprotect-openconnect/gpauth {}); })

```
