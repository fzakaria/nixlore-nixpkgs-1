From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages_{10*,11*}: warn about upcoming removal
Date: Tue, 24 Sep 2024 17:15:16 +0000
Message-ID: <342112.c2371870006@nixpkgs.nixlore.dev>
In-Reply-To: <342112@nixpkgs.nixlore.dev>
References: <342112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342112#issuecomment-2371870006
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Conditioning on `config.allowAliases` is the right knob for this. It looks like two release attrs, `tests.pkg-config.defaultPkgConfigPackages.tensorflow.{aarch64,x86_64}-linux` re-evaluate nixpkgs with a reset `config` causing this issue

It looks like the pkg-config tests re-import nixpkgs but without preserving critical options like `allowAliases` when it probably should: <https://github.com/NixOS/nixpkgs/blob/eb28b94bd14835836b539bc3854a6abf929876d4/pkgs/top-level/pkg-config/tests.nix#L6-L17>

Use `nix-instantiate --eval pkgs/top-level/release.nix --arg nixpkgsArgs '{ config.allowAliases = false; }' -A tests.pkg-config.defaultPkgConfigPackages.tensorflow.x86_64-linux` for reproducing the warning ofborg gets
