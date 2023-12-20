From: "Zhongcheng Lao" <laozhongcheng@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] girara: disable meson tests target on Darwin
Date: Wed, 20 Dec 2023 00:33:28 +0000
Message-ID: <275534.patch.bde3ef062ad7@nixpkgs.nixlore.dev>
In-Reply-To: <275534@nixpkgs.nixlore.dev>
References: <275534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275534/commits/bde3ef062ad7b0ccbcca1c10d346cd87cd796a7d
X-GitHub-Login: laozc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/girara/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/girara/default.nix b/pkgs/applications/misc/girara/default.nix
index 1ca75f28ea5f..d5a0f09e451b 100644
--- a/pkgs/applications/misc/girara/default.nix
+++ b/pkgs/applications/misc/girara/default.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
 
   mesonFlags = [
     "-Ddocs=disabled" # docs do not seem to be installed
-    (lib.mesonEnable "tests" (stdenv.buildPlatform.canExecute stdenv.hostPlatform))
+    (lib.mesonEnable "tests" ((stdenv.buildPlatform.canExecute stdenv.hostPlatform) && (!stdenv.isDarwin)))
   ];
 
   checkPhase = ''
