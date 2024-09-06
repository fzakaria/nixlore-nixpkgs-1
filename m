From: "ocfox" <i@ocfox.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] music-player: 0.2.0-alpha.14 -> unstable-2024-08-24
Date: Fri, 06 Sep 2024 03:39:57 +0000
Message-ID: <339972.patch.1af6eaf93c0b@nixpkgs.nixlore.dev>
In-Reply-To: <339972@nixpkgs.nixlore.dev>
References: <339972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339972/commits/1af6eaf93c0b0e78e16e13d8823e3c00f4af93e5
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update to 0.2.0-alpha.14-unstable-2024-08-24 to fix build
---
 pkgs/by-name/mu/music-player/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mu/music-player/package.nix b/pkgs/by-name/mu/music-player/package.nix
index 137c46343775..7cde9694f8fd 100644
--- a/pkgs/by-name/mu/music-player/package.nix
+++ b/pkgs/by-name/mu/music-player/package.nix
@@ -10,16 +10,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "music-player";
-  version = "0.2.0-alpha.14";
+  version = "0.2.0-alpha.14-unstable-2024-08-24";
 
   src = fetchFromGitHub {
     owner = "tsirysndr";
     repo = "music-player";
-    rev = "v${version}";
-    hash = "sha256-l8Y1fc5v0YDm87b+d3DuMgKFiem6WFfJEASplHoqva0=";
+    # No patch for 0.2.0, diff patch has a big size, temporarily until the next release
+    rev = "cf01ae4d2dcf5c804559250f2c7f922d870ae26d";
+    hash = "sha256-8C8uFnXSBalLD2MUgzzfg4ylvTVecyPJOSUri5jbvkM=";
   };
 
-  cargoHash = "sha256-nnOHuAn+eGf+iiX3QbDTH4zHMQ6KV4QP6RnyBhLMrEc=";
+  cargoHash = "sha256-JmyuA5p6/7jtNuOMWuAuspYYid+dGOeollIlS0DRCIE=";
 
   nativeBuildInputs = [
     protobuf
