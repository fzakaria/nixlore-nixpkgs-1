From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins: don't build generated plugins on hydra
Date: Tue, 28 Jan 2025 08:55:06 +0000
Message-ID: <377508.patch.e8e5cb4bd383@nixpkgs.nixlore.dev>
In-Reply-To: <377508@nixpkgs.nixlore.dev>
References: <377508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377508/commits/e8e5cb4bd383d949b0df880f5c5ca6c7101c22e6
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building generated plugin is really simple and its cost to serve from
hydra greatly outcomes cost of locally building.

This also allows us to merge big rebuilds, where each rebuild is fairly
simple, to master without delaying next branch update by a few hours
(see https://github.com/NixOS/nixpkgs/pull/368843#issuecomment-2564770782)
---
 .../editors/vim/plugins/generated.nix         | 1613 +++++++++++++++++
 .../editors/vim/plugins/update.py             |    1 +
 2 files changed, 1614 insertions(+)

[nixlore: this patch is 417437 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
diff --git a/pkgs/applications/editors/vim/plugins/update.py b/pkgs/applications/editors/vim/plugins/update.py

The whole patch: https://github.com/NixOS/nixpkgs/commit/e8e5cb4bd383d949b0df880f5c5ca6c7101c22e6.patch
