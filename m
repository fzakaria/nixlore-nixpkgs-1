From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] vul: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:02:18 +0000
Message-ID: <601295.patch.24770dbb24c0@nixpkgs.nixlore.dev>
In-Reply-To: <601295@nixpkgs.nixlore.dev>
References: <601295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601295/commits/24770dbb24c027e31bc17361f4ba1dfa29062f72
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vul/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/vu/vul/package.nix b/pkgs/by-name/vu/vul/package.nix
index 39fd55d1e10f..f6d95cf596d4 100644
--- a/pkgs/by-name/vu/vul/package.nix
+++ b/pkgs/by-name/vu/vul/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation {
@@ -15,6 +16,12 @@ stdenv.mkDerivation {
     sha256 = "sha256-NwRUx7WVvexrCdPtckq4Szf5ISy7NVBHX8uAsRtbE+0=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebang of bin/vul
+  buildInputs = [ bashNonInteractive ];
+
   makeFlags = [
     "PREFIX=${placeholder "out"}"
   ];
