From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.moveline-nvim: update and vendor cargo.lock
Date: Fri, 20 Dec 2024 05:03:10 +0000
Message-ID: <366713.patch.d5d221542a39@nixpkgs.nixlore.dev>
In-Reply-To: <366713@nixpkgs.nixlore.dev>
References: <366713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366713/commits/d5d221542a398aa308e2746c83cc3397297e7842
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are on a commit that doesn't exist anymore and the repo doesn't
currently contain a Cargo.lock
---
 .../editors/vim/plugins/moveline-nvim/default.nix   | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/moveline-nvim/default.nix b/pkgs/applications/editors/vim/plugins/moveline-nvim/default.nix
index 812dca19eb08..d388bba794a6 100644
--- a/pkgs/applications/editors/vim/plugins/moveline-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/moveline-nvim/default.nix
@@ -5,22 +5,25 @@
   vimUtils,
 }:
 let
-  version = "2024-07-25";
+  version = "0.3.1-unstable-2023-07-06";
   src = fetchFromGitHub {
     owner = "willothy";
     repo = "moveline.nvim";
-    rev = "9f67f4b9e752a87eea8205f0279f261a16c733d8";
-    hash = "sha256-B4t5+Q4Urx5bGm8glNpYkHhpp/rAhz+lDd2EpWFUYoY=";
+    rev = "570603637be8af20e97b91cf554fef29cab73ca6";
+    hash = "sha256-hq/n48JC1EgJbmb6b/1jQ8MNhbcsJD3wIYaKE1UiU30=";
   };
   moveline-lib = rustPlatform.buildRustPackage {
     inherit src version;
     pname = "moveline-lib";
 
+    # Upstream doesn't contain a cargo lock
+    cargoLock = {
+      lockFile = ./Cargo.lock;
+    };
+
     postPatch = ''
       ln -s ${./Cargo.lock} Cargo.lock
     '';
-
-    cargoHash = "sha256-e9QB4Rfm+tFNrLAHN/nYUQ5PiTET8knQQIQkMH3UFkU=";
   };
 in
 vimUtils.buildVimPlugin {
