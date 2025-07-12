From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman: apply patch for CVE-2025-6032
Date: Sat, 12 Jul 2025 13:47:03 +0000
Message-ID: <424602.patch.ac172dae480d@nixpkgs.nixlore.dev>
In-Reply-To: <424602@nixpkgs.nixlore.dev>
References: <424602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424602/commits/ac172dae480db51b28532896031df080e3d5a40d
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/advisories/GHSA-65gg-3w2w-hr4h

Not bumped to the latest version, 5.5.0 has some changes marked
as breaking.
---
 pkgs/by-name/po/podman/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
index 7224359cb18b..511e530e8274 100644
--- a/pkgs/by-name/po/podman/package.nix
+++ b/pkgs/by-name/po/podman/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   pkg-config,
   installShellFiles,
   buildGoModule,
@@ -87,6 +88,11 @@ buildGoModule rec {
     (replaceVars ./hardcode-paths.patch {
       bin_path = helpersBin;
     })
+    (fetchpatch2 {
+      name = "CVE-2025-6032.patch";
+      url = "https://github.com/containers/podman/commit/726b506acc8a00d99f1a3a1357ecf619a1f798c3.patch?full_index=1";
+      hash = "sha256-QtlQJHDaoyh7ER7tLSUuuxgh6nV4xxivuC+Lh2RswAU=";
+    })
 
     # we intentionally don't build and install the helper so we shouldn't display messages to users about it
     ./rm-podman-mac-helper-msg.patch
