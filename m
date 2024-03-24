From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `iosevka` (with custom build plan)
Date: Sun, 24 Mar 2024 07:44:56 +0000
Message-ID: <261820.c2016724020@nixpkgs.nixlore.dev>
In-Reply-To: <261820@nixpkgs.nixlore.dev>
References: <261820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261820#issuecomment-2016724020
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nerosnm, unfortunately, upstream PR https://github.com/nodejs/gyp-next/pull/216 is not getting enough attention. I’ve pinged the reviewer, so hopefully we’ll get a decision on this change. Meanwhile, I’ve rebased https://github.com/NixOS/nixpkgs/pull/262124.

flake.nix
```nix
{
  inputs = {
    nixpkgs.url = "nixpkgs/nixos-23.11";
    systems.url = "systems";
    # See https://github.com/NixOS/nixpkgs/pull/262124
    nixpkgs-pr-262124.url = "github:NixOS/nixpkgs/refs/pull/262124/head";
  };
  outputs = inputs: {
    legacyPackages = inputs.nixpkgs.lib.genAttrs (import inputs.systems) (system:
      import inputs.nixpkgs {
        localSystem = { inherit system; };
        overlays = [ inputs.self.overlays.backports ];
      });
    overlays.backports = final: prev:
      let
        nodejsPath = inputs.nixpkgs-pr-262124 + "/pkgs/development/web/nodejs";
        nodeVersion = x: final.callPackage (nodejsPath + "/v${x}.nix");
        v18 = nodeVersion "18";
        v20 = nodeVersion "20";
        v21 = nodeVersion "21";
      in
      {
        nodejs_18 = v18 { };
        nodejs-slim_18 = v18 { enableNpm = false; };
        nodejs_20 = v20 { };
        nodejs-slim_20 = v20 { enableNpm = false; };
        nodejs_21 = v21 { };
        nodejs-slim_21 = v21 { enableNpm = false; };
      };
  };
}
```
