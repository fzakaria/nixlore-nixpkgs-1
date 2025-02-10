From: "m1dugh" <romain.le-miere@epita.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gpclient: decouples from gpauth
Date: Mon, 10 Feb 2025 09:51:09 +0000
Message-ID: <380850.patch.1e0738cb0c3f@nixpkgs.nixlore.dev>
In-Reply-To: <380850@nixpkgs.nixlore.dev>
References: <380850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380850/commits/1e0738cb0c3f923a6999a7af050e7ff0b17d5fd2
X-GitHub-Login: m1dugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpclient/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpclient/package.nix b/pkgs/by-name/gp/gpclient/package.nix
index ba983f8d7ab0..405a69df7fce 100644
--- a/pkgs/by-name/gp/gpclient/package.nix
+++ b/pkgs/by-name/gp/gpclient/package.nix
@@ -8,12 +8,21 @@
   perl,
   pkg-config,
   vpnc-scripts,
+  fetchFromGitHub,
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage rec {
   pname = "gpclient";
 
-  inherit (gpauth) version src meta;
+  version = "2.4.1";
+  src = fetchFromGitHub {
+    owner = "yuezk";
+    repo = "GlobalProtect-openconnect";
+    rev = "v${version}";
+    hash = "sha256-MY4JvftrC6sR8M0dFvnGZOkvHIhPRcyct9AG/8527gw=";
+  };
+
+  inherit (gpauth) meta;
 
   buildAndTestSubdir = "apps/gpclient";
   useFetchCargoVendor = true;
