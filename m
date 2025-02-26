From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: kulala-ls
Date: Wed, 26 Feb 2025 14:21:34 +0000
Message-ID: <347263.c2685169821@nixpkgs.nixlore.dev>
In-Reply-To: <347263@nixpkgs.nixlore.dev>
References: <347263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347263#issuecomment-2685169821
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but unfortunately I don't have the permission to approve it. 

Yeah but I need to at least prove to them that `kulala-ls` is a package that is not too niche and should be included in nixpkgs. So I wanted to ask these people who requested these packages to drop their LGTM's 😆 . So thanks for that.

> I've been stuck here before

What I did is include a patch that removes `tree-sitter-cli` from both `package.json`'s that refer to it. Then `tree-sitter` does not get pulled during build time by `install.js`, because it's not included. The `pkg/tree-sitter` grammar tree does specify a build script of `tree-sitter build` but by including `pkgs.tree-sitter` in `nativeBuildInputs` the nix version of tree-sitter can be picked up by npm.

Fun fact: `git clone https://github.com/mistweaverco/kulala-ls && cd kulala-ls && npm i && npm run build` does NOT work on NixOS outside of a build, because the `tree-sitter` binary that is pulled needs to be patched to link to /nix/store entries.
