From: "Marc Jakobi" <marc.jakobi@tiko.energy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tmux-sessionizer: replace `rec` with `let.. in`
Date: Fri, 22 Dec 2023 11:26:13 +0000
Message-ID: <276032.patch.cbc34bb5812a@nixpkgs.nixlore.dev>
In-Reply-To: <276032@nixpkgs.nixlore.dev>
References: <276032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276032/commits/cbc34bb5812a9a43090c7ae2076264caa11c975d
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tmux-sessionizer/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/tmux-sessionizer/default.nix b/pkgs/tools/misc/tmux-sessionizer/default.nix
index ded86b2fff81..e92c0feb8122 100644
--- a/pkgs/tools/misc/tmux-sessionizer/default.nix
+++ b/pkgs/tools/misc/tmux-sessionizer/default.nix
@@ -5,15 +5,18 @@
 , openssl
 , pkg-config
 , Security
-}:
+}: let
 
-rustPlatform.buildRustPackage rec {
-  pname = "tmux-sessionizer";
+  name = "tmux-sessionizer";
   version = "0.3.0";
 
+in rustPlatform.buildRustPackage {
+  pname = name;
+  inherit version;
+
   src = fetchFromGitHub {
     owner = "jrmoulton";
-    repo = pname;
+    repo = name;
     rev = "v${version}";
     hash = "sha256-ZascTDIV9MqPPtK0CHSXUW5gIk/zjRhUB0xATcu7ICM=";
   };
