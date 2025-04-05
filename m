From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixVersions.nix_2_26+: Document differences w/ upstream
Date: Sat, 05 Apr 2025 17:35:05 +0000
Message-ID: <396394.patch.c1538990c6ea@nixpkgs.nixlore.dev>
In-Reply-To: <396394@nixpkgs.nixlore.dev>
References: <396394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396394/commits/c1538990c6ea7d461abae99e24927cbe42ea6d99
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/modular/README.md | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/tools/package-management/nix/modular/README.md b/pkgs/tools/package-management/nix/modular/README.md
index 247bfc8badc5..e6488d2b1e32 100644
--- a/pkgs/tools/package-management/nix/modular/README.md
+++ b/pkgs/tools/package-management/nix/modular/README.md
@@ -4,3 +4,14 @@ This directory follows a directory structure similar to that in the upstream rep
 to make comparisons easier.
 
 The files are maintained separately from the upstream repo, so differences are expected.
+
+## Comparison
+
+### No filesets
+
+Using filesets with a fetched source would require "IFD", as the fetching happens in a derivation, but the filtering must come afterwards, and be done by the evaluator.
+
+### `workDir` attribute
+
+The Nixpkgs for Nix does inherit the `workDir` attribute that determines the location of the subproject to build.
+It is compared to this directory to produce the correct relative path, similar to upstream.
