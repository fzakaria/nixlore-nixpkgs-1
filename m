From: "Marc Jakobi" <marc.jakobi@tiko.energy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tmux-sessionizer: add passthru.tests.version
Date: Fri, 22 Dec 2023 11:26:14 +0000
Message-ID: <276032.patch.fea79f43d336@nixpkgs.nixlore.dev>
In-Reply-To: <276032@nixpkgs.nixlore.dev>
References: <276032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276032/commits/fea79f43d33645ebb180577979a173d2e1208a08
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tmux-sessionizer/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/misc/tmux-sessionizer/default.nix b/pkgs/tools/misc/tmux-sessionizer/default.nix
index e92c0feb8122..a9aa41a9d992 100644
--- a/pkgs/tools/misc/tmux-sessionizer/default.nix
+++ b/pkgs/tools/misc/tmux-sessionizer/default.nix
@@ -5,6 +5,8 @@
 , openssl
 , pkg-config
 , Security
+, testers
+, tmux-sessionizer
 }: let
 
   name = "tmux-sessionizer";
@@ -23,6 +25,10 @@ in rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-lZi72OJ+AnnLxf/zxwAERfy1oW8dE8bGF8hFwwrUXqE=";
 
+  passthru.tests.version = testers.testVersion {
+    package = tmux-sessionizer;
+  };
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [ Security ];
 
