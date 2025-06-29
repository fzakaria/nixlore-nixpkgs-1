From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] homebox: 0.19.0 -> 0.20.0
Date: Sun, 29 Jun 2025 20:07:29 +0000
Message-ID: <421105.patch.2e16d7034a6d@nixpkgs.nixlore.dev>
In-Reply-To: <421105@nixpkgs.nixlore.dev>
References: <421105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421105/commits/2e16d7034a6d90bb6b153859d043623cabbbe605
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/sysadminsmedia/homebox/releases/tag/v0.20.0
---
 doc/release-notes/rl-2511.section.md |  2 ++
 pkgs/by-name/ho/homebox/package.nix  | 20 ++++++++++++--------
 2 files changed, 14 insertions(+), 8 deletions(-)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index dcb6c6555c15..c9a247070be7 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -56,6 +56,8 @@
 
 - The systemd initrd will now respect `x-systemd.wants` and `x-systemd.requires` for reliably unlocking multi-disk bcachefs volumes.
 
+- [`homebox` 0.20.0](https://github.com/sysadminsmedia/homebox/releases/tag/v0.20.0) changed how assets are stored and hashed. It is recommended to back up your database before this update.
+
 - New hardening flags, `strictflexarrays1` and `strictflexarrays3` were made available, corresponding to the gcc/clang options `-fstrict-flex-arrays=1` and `-fstrict-flex-arrays=3` respectively.
 
 - `gramps` has been updated to 6.0.0
diff --git a/pkgs/by-name/ho/homebox/package.nix b/pkgs/by-name/ho/homebox/package.nix
index d3f0be14dfa1..8b3dfa3f00b7 100644
--- a/pkgs/by-name/ho/homebox/package.nix
+++ b/pkgs/by-name/ho/homebox/package.nix
@@ -1,34 +1,34 @@
 {
   lib,
-  buildGo123Module,
+  buildGo124Module,
   fetchFromGitHub,
   pnpm_9,
   nodejs,
-  go_1_23,
+  go_1_24,
   git,
   cacert,
   nixosTests,
 }:
 let
   pname = "homebox";
-  version = "0.19.0";
+  version = "0.20.1";
   src = fetchFromGitHub {
     owner = "sysadminsmedia";
     repo = "homebox";
     rev = "v${version}";
-    hash = "sha256-98V2JnxHnMkW8YD8QekNgKeh9aPp0mcosmGh07GAFaU=";
+    hash = "sha256-QP9Tp9/ooRDVuP228cOqR8LAaSkrr9dumrw7Y9wZ51s=";
   };
 in
-buildGo123Module {
+buildGo124Module {
   inherit pname version src;
 
-  vendorHash = "sha256-SkfYNOyRlcUSfga0g8o7yIvxgdL9SMxgVgRjIcPru0A=";
+  vendorHash = "sha256-GTSFpfql0ebXtZC3LeIZo8VbCZdsbemNK5EarDTRAf0=";
   modRoot = "backend";
   # the goModules derivation inherits our buildInputs and buildPhases
   # Since we do pnpm thing in those it fails if we don't explicitly remove them
   overrideModAttrs = _: {
     nativeBuildInputs = [
-      go_1_23
+      go_1_24
       git
       cacert
     ];
@@ -39,7 +39,7 @@ buildGo123Module {
     inherit pname version;
     src = "${src}/frontend";
     fetcherVersion = 1;
-    hash = "sha256-6Q+tIY5dl5jCQyv1F8btLdJg0oEUGs0Wyu/joVdVhf8=";
+    hash = "sha256-gHQ8Evo31SFmnBHtLDY5j5zZwwVS4fmkT+9VHZJWhfs=";
   };
   pnpmRoot = "../frontend";
 
@@ -65,6 +65,10 @@ buildGo123Module {
   env.CGO_ENABLED = 0;
   doCheck = false;
 
+  tags = [
+    "nodynamic"
+  ];
+
   ldflags = [
     "-s"
     "-w"
