From: "timhae" <timhae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flaresolverr: fix startup issue by disabling GPU acceleration
Date: Fri, 07 Mar 2025 09:30:22 +0000
Message-ID: <387225.c2705959253@nixpkgs.nixlore.dev>
In-Reply-To: <387225@nixpkgs.nixlore.dev>
References: <387225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387225#issuecomment-2705959253
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That failed for me with [this error](https://paste.rs/cPM7F)

I pulled in the changes like so:
```
# flake.nix
  inputs = {
    # TODO: remove once https://github.com/NixOS/nixpkgs/pull/387225 is merged
    nixos-flaresolverr.url = "github:xddxdd/nixpkgs/flaresolverr";
...
# where I use it
  services.flaresolverr = {
    enable = true; # cloudflare captcha proxy for prowlarr
    package =
      inputs.nixos-flaresolverr.legacyPackages.${config.nixpkgs.hostPlatform.system}.flaresolverr;
  };
```
