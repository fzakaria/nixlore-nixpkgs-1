From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] physfs: fix evaluation with Nix < 2.4
Date: Tue, 07 Jan 2025 18:08:27 +0000
Message-ID: <371872.patch.270ba5d60ea5@nixpkgs.nixlore.dev>
In-Reply-To: <371872@nixpkgs.nixlore.dev>
References: <371872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371872/commits/270ba5d60ea51bdf8ef9ce89f8111e2f5306dac6
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/physfs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/physfs/default.nix b/pkgs/development/libraries/physfs/default.nix
index efe5b4bc6a27..3579161169ac 100644
--- a/pkgs/development/libraries/physfs/default.nix
+++ b/pkgs/development/libraries/physfs/default.nix
@@ -14,7 +14,7 @@ let
     };
 
     patches = [
-      ./dont-set-cmake-skip-rpath-${version}.patch
+      (./. + "/dont-set-cmake-skip-rpath-${version}.patch")
     ];
 
     nativeBuildInputs = [ cmake doxygen ];
