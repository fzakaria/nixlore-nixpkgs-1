From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/nixpkgs/read-only:_fix_cross=E2=80=90comp?= =?utf-8?q?ilation?=
Date: Thu, 19 Jun 2025 10:40:10 +0000
Message-ID: <416276.c2987607448@nixpkgs.nixlore.dev>
In-Reply-To: <416276@nixpkgs.nixlore.dev>
References: <416276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416276#issuecomment-2987607448
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Ping – could we fix this mismatch between the modules to fix cross‐compiled systems? With the default module, if `nixpkgs.pkgs` is defined, `_module.args.pkgs` is set to `(config.nixpkgs.pkgs.appendOverlays config.nixpkgs.overlays).__splicedPackages`, which is inconsistent with the read‐only module setting it to `config.nixpkgs.pkgs` directly. I agree that we should fix this at the root (or really, remove splicing entirely), but since that has taken multiple attempts already and is a Nixpkgs structural issue somewhat orthogonal to the NixOS `nixpkgs.*` modules, I don’t think we should block fixing this bug on that. (And it was somewhat painful to debug when I ran into it…)
