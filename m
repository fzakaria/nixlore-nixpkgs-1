From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidal-hifi: 5.18.2 -> 5.19.0
Date: Sun, 27 Apr 2025 22:45:00 +0000
Message-ID: <401305.c2833675427@nixpkgs.nixlore.dev>
In-Reply-To: <401305@nixpkgs.nixlore.dev>
References: <401305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401305#issuecomment-2833675427
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for this monumental effort.

Did this have anything to do with the emergence of <https://github.com/vaxerski/vermilion>'s flake? I notice it doesn't have mention of `castlabs-electron` in Nix code, does it need this treatment?

Regarding: https://github.com/NixOS/nixpkgs/issues/366368
> i'm also not too sure about supporting NIXOS_OZONE_WL because if you go to settings -> advanced there's a Wayland support toggle, which i'm pretty sure enables the same flags as NIXOS_OZONE_WL

Personally, I don't want the program to decide, I want the Nix configuration to decide, per-session. Sure, the user can always override the package and make a wrapper to force it, but they probably also expect `NIXOS_OZONE_WL` to work globally.

I did not test on native Wayland. Digging in the source to find how it sets the command line, I get stuck on `setManagedFlagsFromSettings` because I don't know how the Electron `App` API works. Either way, I don't think we should make a habit of relying on programs to monkey-patch their own arguments.

---
I wouldn't mind being removed as a maintainer, but I do get notifications when @r-ryantm updates the source hash.
