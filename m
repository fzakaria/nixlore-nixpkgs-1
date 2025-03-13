From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treewide: use hash instead of sha256 attrbute for sri hashes
Date: Thu, 13 Mar 2025 08:57:05 +0000
Message-ID: <389461.patch.29d421a3c01f@nixpkgs.nixlore.dev>
In-Reply-To: <389461@nixpkgs.nixlore.dev>
References: <389461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389461/commits/29d421a3c01ff60d9377e8d3395cdd338cd5c870
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes were made with the following command pipe:

nix run nixpkgs#silver-searcher -- -0G '\.nix$' -l ' sha256 *= *"sha256-' pkgs/by-name \
| xargs -0 nix run nixpkgs#gnused -- -i -e 's/ sha256 *= *"sha256-/ hash = "sha256-/'

and then manually fixing packages that use inherit sha256
---
[nixlore: this commit changes 2776 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/29d421a3c01ff60d9377e8d3395cdd338cd5c870.patch
