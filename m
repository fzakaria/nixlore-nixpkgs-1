From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qownnotes: fixup botan2 ldflags
Date: Sat, 24 Aug 2024 02:38:14 +0000
Message-ID: <336920.patch.af57384c8d31@nixpkgs.nixlore.dev>
In-Reply-To: <336920@nixpkgs.nixlore.dev>
References: <336920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336920/commits/af57384c8d3131f0bbf2c0a7d954683b706de6cb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/qownnotes/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/office/qownnotes/default.nix b/pkgs/applications/office/qownnotes/default.nix
index 049b42931d82..2f213abfd0c3 100644
--- a/pkgs/applications/office/qownnotes/default.nix
+++ b/pkgs/applications/office/qownnotes/default.nix
@@ -30,6 +30,11 @@ stdenv.mkDerivation {
     hash = "sha256-+yWVlGeUGSOK3YMHEsrpNGWR/YqWWulSJDnwsNgXW7A=";
   };
 
+  postPatch = ''
+    substituteInPlace cmake/FindBotan2.cmake \
+      --replace-fail Botan2_LDFLAGS_OTHER Botan2_LDFLAGS
+  '';
+
   nativeBuildInputs = [
     cmake
     qttools
