From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Wed, 24 Jul 2024 14:32:53 +0000
Message-ID: <318226.rc1689934019@nixpkgs.nixlore.dev>
In-Reply-To: <318226.rc1689000052@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev> <318226.rc1689000052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1689934019
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh

It wouldn’t change impure workflows since it’s conditioned on a Nixpkgs‐specific environment variable, and it would avoid further potential fallout because packages do sometimes ship binaries in `/lib` and `/share`. What we want is just to separate out CMake paths from binary paths and the patch would accomplish that precisely. I worry about arcane failures down the line if we do a half‐measure. If we set it in a hook like I proposed in https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1689604322 then it’d work properly for `nix develop` derivation debugging too. I lean towards doing the patch for that reason. That said, obviously not having to patch the code is an advantage in itself.
