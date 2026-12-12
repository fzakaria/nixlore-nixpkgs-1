From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] libnfc-nci: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 08:54:50 +0000
Message-ID: <601201.patch.88e9f4ad6310@nixpkgs.nixlore.dev>
In-Reply-To: <601201@nixpkgs.nixlore.dev>
References: <601201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601201/commits/88e9f4ad6310bc54bc4f817d2a1f7fc406b6bc81
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnfc-nci/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libnfc-nci/package.nix b/pkgs/by-name/li/libnfc-nci/package.nix
index a3038946c7d2..b47a6ef24098 100644
--- a/pkgs/by-name/li/libnfc-nci/package.nix
+++ b/pkgs/by-name/li/libnfc-nci/package.nix
@@ -19,9 +19,12 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-eIYey7N3CWomEDYQ8OVdx/f6vZN+TavYhNMiYh5KJPo=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
     autoreconfHook
+    pkg-config
   ];
 
   configureFlags = [
