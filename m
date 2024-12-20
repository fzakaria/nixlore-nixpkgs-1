From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] vimPlugins: consolidate non generated plugins
Date: Fri, 20 Dec 2024 18:47:48 +0000
Message-ID: <366898.patch.497f030efb8c@nixpkgs.nixlore.dev>
In-Reply-To: <366898@nixpkgs.nixlore.dev>
References: <366898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366898/commits/497f030efb8cb02a9511a129289911bce576a467
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We dont want to keep polluting the plugins folder. Moving to a folder
for non-generated plugins that only exist in overrides to be part of the
package set.
---
 .../plugins/LanguageClient-neovim/default.nix |   51 -
 .../vim/plugins/avante-nvim/default.nix       |   87 -
 .../editors/vim/plugins/blink-cmp/default.nix |   58 -
 .../vim/plugins/codesnap-nvim/default.nix     |   71 -
 .../editors/vim/plugins/cord-nvim/default.nix |   74 -
 .../vim/plugins/moveline-nvim/Cargo.lock      |  362 --
 .../vim/plugins/moveline-nvim/default.nix     |   49 -
 .../LanguageClient-neovim/default.nix         |   51 +
 .../non-generated/avante-nvim/default.nix     |   87 +
 .../non-generated/blink-cmp/default.nix       |   58 +
 .../non-generated/codesnap-nvim/default.nix   |   71 +
 .../non-generated/cord-nvim/default.nix       |   74 +
 .../non-generated/moveline-nvim/Cargo.lock    |  362 ++
 .../non-generated/moveline-nvim/default.nix   |   49 +
 .../non-generated/nvim-spectre/default.nix    |   61 +
 .../plugins/non-generated/sg-nvim/default.nix |   69 +
 .../plugins/non-generated/sniprun/default.nix |   77 +
 .../non-generated/sniprun/fix-paths.patch     |   15 +
 .../plugins/non-generated/vim-clap/Cargo.lock | 3900 +++++++++++++++++
 .../non-generated/vim-clap/default.nix        |   74 +
 .../vim-markdown-composer/default.nix         |   49 +
 .../vim/plugins/nvim-spectre/default.nix      |   61 -
 .../editors/vim/plugins/overrides.nix         |   22 +-
 .../editors/vim/plugins/sg-nvim/default.nix   |   69 -
 .../editors/vim/plugins/sniprun/default.nix   |   77 -
 .../vim/plugins/sniprun/fix-paths.patch       |   15 -
 .../editors/vim/plugins/vim-clap/Cargo.lock   | 3900 -----------------
 .../editors/vim/plugins/vim-clap/default.nix  |   74 -
 .../plugins/vim-markdown-composer/default.nix |   49 -
 29 files changed, 5008 insertions(+), 5008 deletions(-)
 delete mode 100644 pkgs/applications/editors/vim/plugins/LanguageClient-neovim/default.nix
 delete mode 100644 pkgs/applications/editors/vim/plugins/avante-nvim/default.nix
 delete mode 100644 pkgs/applications/editors/vim/plugins/blink-cmp/default.nix
 delete mode 100644 pkgs/applications/editors/vim/plugins/codesnap-nvim/default.nix
 delete mode 100644 pkgs/applications/editors/vim/plugins/cord-nvim/default.nix
 delete mode 100644 pkgs/applications/editors/vim/plugins/moveline-nvim/Cargo.lock
 delete mode 100644 pkgs/applications/editors/vim/plugins/moveline-nvim/default.nix
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/LanguageClient-neovim/default.nix
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/blink-cmp/default.nix
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/codesnap-nvim/default.nix
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/moveline-nvim/Cargo.lock
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/moveline-nvim/default.nix
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/nvim-spectre/default.nix
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/sg-nvim/default.nix
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/sniprun/default.nix
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/sniprun/fix-paths.patch
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/vim-clap/Cargo.lock
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/vim-clap/default.nix
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/vim-markdown-composer/default.nix
 delete mode 100644 pkgs/applications/editors/vim/plugins/nvim-spectre/default.nix
 delete mode 100644 pkgs/applications/editors/vim/plugins/sg-nvim/default.nix
 delete mode 100644 pkgs/applications/editors/vim/plugins/sniprun/default.nix
 delete mode 100644 pkgs/applications/editors/vim/plugins/sniprun/fix-paths.patch
 delete mode 100644 pkgs/applications/editors/vim/plugins/vim-clap/Cargo.lock
 delete mode 100644 pkgs/applications/editors/vim/plugins/vim-clap/default.nix
 delete mode 100644 pkgs/applications/editors/vim/plugins/vim-markdown-composer/default.nix

[nixlore: this patch is 267991 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/vim/plugins/LanguageClient-neovim/default.nix b/pkgs/applications/editors/vim/plugins/LanguageClient-neovim/default.nix
diff --git a/pkgs/applications/editors/vim/plugins/avante-nvim/default.nix b/pkgs/applications/editors/vim/plugins/avante-nvim/default.nix
diff --git a/pkgs/applications/editors/vim/plugins/blink-cmp/default.nix b/pkgs/applications/editors/vim/plugins/blink-cmp/default.nix
diff --git a/pkgs/applications/editors/vim/plugins/codesnap-nvim/default.nix b/pkgs/applications/editors/vim/plugins/codesnap-nvim/default.nix
diff --git a/pkgs/applications/editors/vim/plugins/cord-nvim/default.nix b/pkgs/applications/editors/vim/plugins/cord-nvim/default.nix
diff --git a/pkgs/applications/editors/vim/plugins/moveline-nvim/Cargo.lock b/pkgs/applications/editors/vim/plugins/moveline-nvim/Cargo.lock
diff --git a/pkgs/applications/editors/vim/plugins/moveline-nvim/default.nix b/pkgs/applications/editors/vim/plugins/moveline-nvim/default.nix
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/LanguageClient-neovim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/LanguageClient-neovim/default.nix
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/blink-cmp/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/blink-cmp/default.nix
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/codesnap-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/codesnap-nvim/default.nix
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/moveline-nvim/Cargo.lock b/pkgs/applications/editors/vim/plugins/non-generated/moveline-nvim/Cargo.lock
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/moveline-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/moveline-nvim/default.nix
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/nvim-spectre/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/nvim-spectre/default.nix
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/sg-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/sg-nvim/default.nix
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/sniprun/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/sniprun/default.nix
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/sniprun/fix-paths.patch b/pkgs/applications/editors/vim/plugins/non-generated/sniprun/fix-paths.patch
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/Cargo.lock b/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/Cargo.lock
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/default.nix
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vim-markdown-composer/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vim-markdown-composer/default.nix
diff --git a/pkgs/applications/editors/vim/plugins/nvim-spectre/default.nix b/pkgs/applications/editors/vim/plugins/nvim-spectre/default.nix
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
diff --git a/pkgs/applications/editors/vim/plugins/sg-nvim/default.nix b/pkgs/applications/editors/vim/plugins/sg-nvim/default.nix
diff --git a/pkgs/applications/editors/vim/plugins/sniprun/default.nix b/pkgs/applications/editors/vim/plugins/sniprun/default.nix
diff --git a/pkgs/applications/editors/vim/plugins/sniprun/fix-paths.patch b/pkgs/applications/editors/vim/plugins/sniprun/fix-paths.patch
diff --git a/pkgs/applications/editors/vim/plugins/vim-clap/Cargo.lock b/pkgs/applications/editors/vim/plugins/vim-clap/Cargo.lock
diff --git a/pkgs/applications/editors/vim/plugins/vim-clap/default.nix b/pkgs/applications/editors/vim/plugins/vim-clap/default.nix
diff --git a/pkgs/applications/editors/vim/plugins/vim-markdown-composer/default.nix b/pkgs/applications/editors/vim/plugins/vim-markdown-composer/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/497f030efb8cb02a9511a129289911bce576a467.patch
