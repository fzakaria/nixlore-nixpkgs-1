From: "Bence Madarasz" <msbence.kfg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gftp: workaround incompatible pointer types
Date: Fri, 09 May 2025 16:36:23 +0000
Message-ID: <405643.patch.ac89effaa30f@nixpkgs.nixlore.dev>
In-Reply-To: <405643@nixpkgs.nixlore.dev>
References: <405643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405643/commits/ac89effaa30f705e1b934786f389095bec02ee7a
X-GitHub-Login: msbence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gftp/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/gf/gftp/package.nix b/pkgs/by-name/gf/gftp/package.nix
index 9f6a1f4fb2f8..4d7db1e79dc8 100644
--- a/pkgs/by-name/gf/gftp/package.nix
+++ b/pkgs/by-name/gf/gftp/package.nix
@@ -25,6 +25,10 @@ stdenv.mkDerivation rec {
     hash = "sha256-0zdv2oYl24BXh61IGCWby/2CCkzNjLpDrAFc0J89Pw4=";
   };
 
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-incompatible-pointer-types" # https://github.com/masneyb/gftp/issues/178
+  ];
+
   nativeBuildInputs = [
     autoconf
     automake
