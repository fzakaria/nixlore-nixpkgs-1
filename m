From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] misskey: apply patch for CVE-2025-24896
Date: Mon, 10 Mar 2025 21:40:41 +0000
Message-ID: <388822.patch.901f7eecd67a@nixpkgs.nixlore.dev>
In-Reply-To: <388822@nixpkgs.nixlore.dev>
References: <388822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388822/commits/901f7eecd67aaed05611814218432dc9dfc22d98
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrade does not appear to be straightforward.

https://github.com/misskey-dev/misskey/security/advisories/GHSA-w98m-j6hq-cwjm
---
 pkgs/by-name/mi/misskey/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/mi/misskey/package.nix b/pkgs/by-name/mi/misskey/package.nix
index df5907190c31..6fe2fe4d4be5 100644
--- a/pkgs/by-name/mi/misskey/package.nix
+++ b/pkgs/by-name/mi/misskey/package.nix
@@ -3,6 +3,7 @@
   lib,
   nixosTests,
   fetchFromGitHub,
+  fetchpatch,
   nodejs,
   pnpm_9,
   makeWrapper,
@@ -28,6 +29,15 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  patches = [
+    (fetchpatch {
+      # https://github.com/misskey-dev/misskey/security/advisories/GHSA-w98m-j6hq-cwjm
+      name = "CVE-2025-24896.patch";
+      url = "https://github.com/misskey-dev/misskey/commit/ba9f295ef2bf31cc90fa587e20b9a7655b7a1824.patch";
+      hash = "sha256-jNl2AdLaG3v8QB5g/UPTupdyP1yGR0WcWull7EA7ogs=";
+    })
+  ];
+
   nativeBuildInputs = [
     nodejs
     pnpm_9.configHook
