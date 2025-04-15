From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aapt, apksigner: add NixOS/android to maintainers
Date: Tue, 15 Apr 2025 09:19:24 +0000
Message-ID: <398810.patch.8a2631f0c924@nixpkgs.nixlore.dev>
In-Reply-To: <398810@nixpkgs.nixlore.dev>
References: <398810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398810/commits/8a2631f0c924d90c68e4b438b25366f705aaddd2
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aa/aapt/package.nix      | 2 +-
 pkgs/by-name/ap/apksigner/package.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aa/aapt/package.nix b/pkgs/by-name/aa/aapt/package.nix
index c9944f844520..53bec816b815 100644
--- a/pkgs/by-name/aa/aapt/package.nix
+++ b/pkgs/by-name/aa/aapt/package.nix
@@ -50,7 +50,7 @@ stdenvNoCC.mkDerivation rec {
     mainProgram = "aapt2";
     homepage = "https://developer.android.com/tools/aapt2";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ linsui ];
+    maintainers = with lib.maintainers; [ linsui ] ++ lib.teams.android.members;
     platforms = lib.platforms.unix;
     badPlatforms = [
       # The linux executable only supports x86_64
diff --git a/pkgs/by-name/ap/apksigner/package.nix b/pkgs/by-name/ap/apksigner/package.nix
index 108d15a89e99..84391b020bdc 100644
--- a/pkgs/by-name/ap/apksigner/package.nix
+++ b/pkgs/by-name/ap/apksigner/package.nix
@@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
     mainProgram = "apksigner";
     homepage = "https://developer.android.com/studio/command-line/apksigner";
     license = licenses.asl20;
-    maintainers = with maintainers; [ linsui ];
+    maintainers = with maintainers; [ linsui ] ++ lib.teams.android.members;
     platforms = platforms.unix;
   };
 }
