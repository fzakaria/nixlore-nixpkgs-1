From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] glibc: fix builds with bolt
Date: Tue, 21 Jan 2025 06:09:04 +0000
Message-ID: <375435.patch.ebe6bca005de@nixpkgs.nixlore.dev>
In-Reply-To: <375435@nixpkgs.nixlore.dev>
References: <375435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375435/commits/ebe6bca005de2904a3cb4a30a8a8827175a1d1a2
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glibc/common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index 5117d420463b..c37cf2bf1758 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -64,6 +64,9 @@ stdenv.mkDerivation (
 
     enableParallelBuilding = true;
 
+    # Bolt works best with clang
+    dontUseBolt = stdenv.cc.isGNU;
+
     patches =
       [
         /*
