From: "Ivan Petkov" <ivanppetkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lixPackageSets.nix-eval-jobs: add `nix` passthru attribute
Date: Sun, 06 Apr 2025 17:15:40 +0000
Message-ID: <396601.patch.4567e55d048b@nixpkgs.nixlore.dev>
In-Reply-To: <396601@nixpkgs.nixlore.dev>
References: <396601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396601/commits/4567e55d048b0afc778a4ee7757fac16106f924f
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-eval-jobs is intimately tied to a specific Nix/Lix release and the
Nix specific version includes a passthru attribute so downstream users
can easily refer to it.

Propagating the same pattern for the Lix version allows it to more
readily be used as a drop in replacement.
---
 .../tools/package-management/lix/common-nix-eval-jobs.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/tools/package-management/lix/common-nix-eval-jobs.nix b/pkgs/tools/package-management/lix/common-nix-eval-jobs.nix
index d3be7a626d97..8206dc355127 100644
--- a/pkgs/tools/package-management/lix/common-nix-eval-jobs.nix
+++ b/pkgs/tools/package-management/lix/common-nix-eval-jobs.nix
@@ -40,6 +40,14 @@ stdenv.mkDerivation {
   # point 'nix edit' and ofborg at the file that defines the attribute,
   # not this common file.
   pos = builtins.unsafeGetAttrPos "version" args;
+
+  # Since this package is intimately tied to a specific Nix release, we
+  # propagate the Nix used for building it to make it easier for users
+  # downstream to reference it.
+  passthru = {
+    nix = lix;
+  };
+
   meta = {
     description = "Hydra's builtin `hydra-eval-jobs` as a standalone tool";
     mainProgram = "nix-eval-jobs";
