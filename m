From: "mangoiv" <contact@mangoiv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auto-cpufreq: relax bounds of ps-util for version 2.5.0
Date: Mon, 24 Mar 2025 09:39:36 +0000
Message-ID: <392666.patch.a522ebe64968@nixpkgs.nixlore.dev>
In-Reply-To: <392666@nixpkgs.nixlore.dev>
References: <392666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392666/commits/a522ebe64968368475955ea130988e04cb6127f3
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/auto-cpufreq/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/au/auto-cpufreq/package.nix b/pkgs/by-name/au/auto-cpufreq/package.nix
index be9060cb18cd..595d5e34591d 100644
--- a/pkgs/by-name/au/auto-cpufreq/package.nix
+++ b/pkgs/by-name/au/auto-cpufreq/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  fetchpatch,
   replaceVars,
   gobject-introspection,
   wrapGAppsHook3,
@@ -57,6 +58,13 @@ python3Packages.buildPythonPackage rec {
     ./prevent-install-and-copy.patch
     # patch to prevent update
     ./prevent-update.patch
+
+    # ps-util python package bounds are too strict for version 2.5.0
+    (fetchpatch {
+      name = "auto-cpufreq-2.5.0-ps-util-relax-constraints.patch";
+      url = "https://github.com/AdnanHodzic/auto-cpufreq/commit/8f026ac6497050c0e07c55b751c4b80401e932ec.patch";
+      sha256 = "sha256-hcEcuy7oW4fZgfOLSap3pnWk7H1Q757tgfl7HIUyWiM=";
+    })
   ];
 
   postPatch = ''
