From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `iosevka` (with custom build plan)
Date: Mon, 23 Oct 2023 15:50:09 +0000
Message-ID: <261820.c1775502830@nixpkgs.nixlore.dev>
In-Reply-To: <261820@nixpkgs.nixlore.dev>
References: <261820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261820#issuecomment-1775502830
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nerosnm, sorry if this is a bit late, it looks like staging branch bumped LLVM/clang version used on macOS, so Node.js **v18** build fails due to `-Wenum-constexpr-conversion` errors (https://github.com/NixOS/nixpkgs/pull/253009 implies that v18 patch was dropped because it was cherry-picked upstream, but it doesn’t look like it was released).

If you are not cherry-picking changes from the PR on top of stable Nixpkgs branch fork, you can apply the PR as an overlay, for example:
```nix
{
  inputs = {
    nixpkgs.url = "nixpkgs/nixos-23.05";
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
        v14 = nodeVersion "14";
        v16 = nodeVersion "16";
        v18 = nodeVersion "18";
        v20 = nodeVersion "20";
      in
      {
        nodejs_14 = v14 { openssl = final.openssl_1_1; };
        nodejs-slim_14 = v14 { enableNpm = false; openssl = final.openssl_1_1; };
        nodejs_16 = v16 { };
        nodejs-slim_16 = v16 { enableNpm = false; };
        nodejs_18 = v18 { };
        nodejs-slim_18 = v18 { enableNpm = false; };
        nodejs_20 = v20 { };
        nodejs-slim_20 = v20 { enableNpm = false; };
      };
  };
}
```
