From: "naillizard" <1164234+naillizard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] aws-nuke: from rebuy-de/aws-nuke to ekristen/aws-nuke
Date: Sat, 05 Oct 2024 04:34:24 +0000
Message-ID: <346590.patch.b3c365726728@nixpkgs.nixlore.dev>
In-Reply-To: <346590@nixpkgs.nixlore.dev>
References: <346590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346590/commits/b3c365726728fab02cbfe44b0da08441d6b9523c
X-GitHub-Login: naillizard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2411.section.md   |  6 +++-
 pkgs/tools/admin/aws-nuke/default.nix         | 30 +++++++++----------
 2 files changed, 20 insertions(+), 16 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index a992008a4e1b..435541abcaf8 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -173,6 +173,10 @@
 
 - [Fedimint](https://github.com/fedimint/fedimint), a module based system for building federated applications (Federated E-Cash Mint). Available as [services.fedimintd](#opt-services.fedimintd).
 
+## Module updates {#sec-release-24.11-module-updates}
+
+- [rebuy-de/aws-nuke](https://github.com/rebuy-de/aws-nuke) is no longer maintained, updated to [ekristen/aws-nuke](https://github.com/ekristen/aws-nuke) as per recommendation from `rebuy-de/aws-nuke` maintainers.
+
 ## Backward Incompatibilities {#sec-release-24.11-incompatibilities}
 
 - The `sound` options have been removed or renamed, as they had a lot of unintended side effects. See [below](#sec-release-24.11-migration-sound) for details.
@@ -693,7 +697,7 @@ and only if, _any_ of the compatible strings in the overlay match _any_ of the c
 To provide some examples:
 
 | Overlay `compatible` | DT `compatible` | Pre-24.11 behavior | Correct behavior | Notes                                      |
-|----------------------|-----------------|--------------------|------------------|--------------------------------------------|
+| -------------------- | --------------- | ------------------ | ---------------- | ------------------------------------------ |
 | `"foo"`              | `"foo", "bar"`  | match              | match            | Most common use case does not change       |
 | `"foo"`              | `"foobar"`      | match              | no match         | Substrings should not be matched           |
 | `"foo bar"`          | `"foo", "bar"`  | match              | no match         | Separators should not be matched to spaces |
diff --git a/pkgs/tools/admin/aws-nuke/default.nix b/pkgs/tools/admin/aws-nuke/default.nix
index af8acd946fb1..dcd5ecfa939c 100644
--- a/pkgs/tools/admin/aws-nuke/default.nix
+++ b/pkgs/tools/admin/aws-nuke/default.nix
@@ -1,23 +1,23 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-, installShellFiles
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
 }:
-
 buildGoModule rec {
   pname = "aws-nuke";
-  version = "2.25.0";
+  version = "3.26.0";
 
   src = fetchFromGitHub {
-    owner = "rebuy-de";
+    owner = "ekristen";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-Yc9GXdcSKPvwddh+QU2/pBC0XIqA53wpd0VNKOqppbU=";
+    hash = "sha256-MwXFJYKSg6kjTuffOgsl2DIJKW8RMsfwApiYIKA+HWU=";
   };
 
-  vendorHash = "sha256-FZ92JoyPYysYhl7iQZ8X32BDyNKL1UbOgq7EhHyqb5A=";
+  vendorHash = "sha256-foBVhvNH5Wh07eF1w3/dWmzXg1Dpm9IDm5PfBl1BGWQ=";
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [installShellFiles];
 
   overrideModAttrs = _: {
     preBuild = ''
@@ -27,9 +27,9 @@ buildGoModule rec {
 
   doCheck = false;
 
-  subPackages = [ "." ];
+  subPackages = ["."];
 
-  ldflags = [ "-s" "-w" ];
+  ldflags = ["-s" "-w" "-extldflags=\"-static\""];
 
   postInstall = ''
     installShellCompletion --cmd aws-nuke \
@@ -40,10 +40,10 @@ buildGoModule rec {
 
   meta = with lib; {
     description = "Nuke a whole AWS account and delete all its resources";
-    homepage = "https://github.com/rebuy-de/aws-nuke";
-    changelog = "https://github.com/rebuy-de/aws-nuke/releases/tag/v${version}";
+    homepage = "https://github.com/ekristen/aws-nuke";
+    changelog = "https://github.com/ekristen/aws-nuke/releases/tag/v${version}";
     license = licenses.mit;
-    maintainers = with maintainers; [ grahamc ];
+    maintainers = with maintainers; [grahamc];
     mainProgram = "aws-nuke";
   };
 }
