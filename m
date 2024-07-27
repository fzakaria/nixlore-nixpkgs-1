From: "Aly Raffauf" <aly@raffauflabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofi-bluetooth: add bc to binPath
Date: Sat, 27 Jul 2024 19:31:27 +0000
Message-ID: <330487.patch.f2134034408c@nixpkgs.nixlore.dev>
In-Reply-To: <330487@nixpkgs.nixlore.dev>
References: <330487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330487/commits/f2134034408cbd2c7dfda87881d1c1f2e7f33796
X-GitHub-Login: alyraffauf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rofi-bluetooth/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/rofi-bluetooth/default.nix b/pkgs/applications/misc/rofi-bluetooth/default.nix
index 31f9103a7628..4eb757422ae7 100644
--- a/pkgs/applications/misc/rofi-bluetooth/default.nix
+++ b/pkgs/applications/misc/rofi-bluetooth/default.nix
@@ -2,6 +2,7 @@
 , stdenv
 , fetchFromGitHub
 , makeWrapper
+, bc
 , bluez
 }:
 
@@ -25,7 +26,7 @@ stdenv.mkDerivation {
     install -D --target-directory=$out/bin/ ./rofi-bluetooth
 
     wrapProgram $out/bin/rofi-bluetooth \
-      --prefix PATH ":" ${lib.makeBinPath [ bluez ] }
+      --prefix PATH ":" ${lib.makeBinPath [ bc bluez ] }
 
     runHook postInstall
   '';
