From: "burmudar" <burmudar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.pyqt6-webengine
Date: Tue, 19 Dec 2023 18:33:21 +0000
Message-ID: <275464.c1863287029@nixpkgs.nixlore.dev>
In-Reply-To: <275464@nixpkgs.nixlore.dev>
References: <275464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275464#issuecomment-1863287029
X-GitHub-Login: burmudar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you confirm what channel you're using? Metadata just gave 'nixpkgs' and a path.

I think I am not using channels but using flakes, so here are the flake inputs
```
Inputs:
├───cloudflare-caddy: github:burmudar/nix-cloudflare-caddy/023e81a435cf85802baddd3a1435ef3dc42261e1
│   └───nixpkgs follows input 'nixpkgs'
├───cloudflare-dns-ip: github:burmudar/cloudflare-dns-ip/fc70ec9c564e96a1451b17edc060f27157c406c2
│   └───nixpkgs follows input 'nixpkgs'
├───darwin: github:lnl7/nix-darwin/4b9b83d5a92e8c1fbfd8eb27eda375908c11ec4d
│   └───nixpkgs follows input 'nixpkgs'
├───darwin-nixpkgs: github:NixOS/nixpkgs/ca145534ebd23811ba134772592fedc2f9a17a95
├───flake-utils: github:numtide/flake-utils/4022d587cbbfd70fe950c1e2083a02621806a725
│   └───systems: github:nix-systems/default/da67096a3b9bf56a91d16901293e51ba5b49a27e
├───home-manager: github:nix-community/home-manager/1488651d02c1a7a15e284210f0d380a62d8d8cef
│   └───nixpkgs follows input 'darwin-nixpkgs'
├───neovim-nightly-overlay: github:nix-community/neovim-nightly-overlay/8dcda7a48bcef8869bc8fa6c3083953b12df6361
│   ├───flake-compat: github:edolstra/flake-compat/0f9255e01c2351cc7d116c072cb317785dd33b33
│   ├───flake-parts: github:hercules-ci/flake-parts/34fed993f1674c8d06d58b37ce1e0fe5eebcb9f5
│   │   └───nixpkgs-lib follows input 'neovim-nightly-overlay/nixpkgs'
│   ├───hercules-ci-effects: github:hercules-ci/hercules-ci-effects/31b6cd7569191bfcd0a548575b0e2ef953ed7d09
│   │   ├───flake-parts: github:hercules-ci/flake-parts/c9afaba3dfa4085dbd2ccb38dfade5141e33d9d4
│   │   │   └───nixpkgs-lib follows input 'neovim-nightly-overlay/hercules-ci-effects/nixpkgs'
│   │   └───nixpkgs follows input 'neovim-nightly-overlay/nixpkgs'
│   ├───neovim-flake: github:neovim/neovim/80f75d063d2fd2fabf0584a0167920af647f6e9e?dir=contrib
│   │   ├───flake-utils: github:numtide/flake-utils/ff7b65b44d01cf9ba6a71320833626af21126384
│   │   │   └───systems: github:nix-systems/default/da67096a3b9bf56a91d16901293e51ba5b49a27e
│   │   └───nixpkgs follows input 'neovim-nightly-overlay/nixpkgs'
│   └───nixpkgs follows input 'unstable-nixpkgs'
├───nixpkgs: github:NixOS/nixpkgs/1e2e384c5b7c50dbf8e9c441a9e58d85f408b01f
├───rust-overlay: github:oxalica/rust-overlay/20fd62b0891707a1db8117d09fc3e65a1cd0f6d7
│   ├───flake-utils: github:numtide/flake-utils/cfacdce06f30d2b68473a46042957675eebb3401
│   │   └───systems: github:nix-systems/default/da67096a3b9bf56a91d16901293e51ba5b49a27e
│   └───nixpkgs follows input 'nixpkgs'
└───unstable-nixpkgs: github:NixOS/nixpkgs/886c9aee6ca9324e127f9c2c4e6f68c2641c8256
```
And then with the above build `nix build "nixpkgs#python311Packages.pyqt6-webengine"` - I'll edit the issue to reflect this 🙏🏼 

Just in case here is my channel output
```
nix-channel --list
darwin https://github.com/LnL7/nix-darwin/archive/master.tar.gz
home-manager https://github.com/nix-community/home-manager/archive/master.tar.gz
nixpkgs https://nixos.org/channels/nixpkgs-unstable
```
