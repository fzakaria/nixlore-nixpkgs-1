From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] elfio: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:44:02 +0000
Message-ID: <601276.patch.2cabaf8be867@nixpkgs.nixlore.dev>
In-Reply-To: <601276@nixpkgs.nixlore.dev>
References: <601276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601276/commits/2cabaf8be867b9a9f37e35eaa14293854287fd1d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elfio/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/el/elfio/package.nix b/pkgs/by-name/el/elfio/package.nix
index 5d6c06773f7e..aadcea93f8d7 100644
--- a/pkgs/by-name/el/elfio/package.nix
+++ b/pkgs/by-name/el/elfio/package.nix
@@ -32,9 +32,12 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ cmake ];
 
-  nativeCheckInputs = [
+  checkInputs = [
     boost
     gtest
   ];
