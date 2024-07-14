From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-ld: Support 32-bit portability
Date: Sun, 14 Jul 2024 13:37:08 +0000
Message-ID: <326948.r2176656639@nixpkgs.nixlore.dev>
In-Reply-To: <326948@nixpkgs.nixlore.dev>
References: <326948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326948#pullrequestreview-2176656639
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a good start.

Perhaps instead of special variants, this could be structured more generically as `programs.nix-ld.systems.<system>` where each system attribute is a submodule containing `{ package = ...; ldso = ...; libraries = ...; }`. The existing `package` and `libraries` options are passed down to `programs.nix-ld.systems.${pkgs.system}`. This should make it more composable and support prebuilt binaries for `boot.binfmt.emulatedSystems`.

In this scheme, we can add `support32Bit` which would be a convenience shortcut that determines the corresponding 32-bit `system` (e.g., `armv7l-linux`), the package set (e.g., `pkgsCross.armv7l-hf-multiplatform`), and the default `libraries` to insert.
