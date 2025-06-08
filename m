From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftpm2nix: support workspace-state.json v7
Date: Sun, 08 Jun 2025 04:54:58 +0000
Message-ID: <414914.patch.cc11088180a6@nixpkgs.nixlore.dev>
In-Reply-To: <414914@nixpkgs.nixlore.dev>
References: <414914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414914/commits/cc11088180a698f24261fb3e135a395841ed559a
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only difference from v6 is an experimental `prebuilts` array which
does not seem to affect swiftpm2nix.

See: https://github.com/swiftlang/swift-package-manager/blob/main/Sources/Workspace/Workspace%2BState.swift
---
 pkgs/development/compilers/swift/swiftpm2nix/support.nix    | 2 +-
 pkgs/development/compilers/swift/swiftpm2nix/swiftpm2nix.sh | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/swift/swiftpm2nix/support.nix b/pkgs/development/compilers/swift/swiftpm2nix/support.nix
index 1822c1c742a2..97811250af4d 100644
--- a/pkgs/development/compilers/swift/swiftpm2nix/support.nix
+++ b/pkgs/development/compilers/swift/swiftpm2nix/support.nix
@@ -18,7 +18,7 @@ rec {
   # Derive a pin file from workspace state.
   mkPinFile =
     workspaceState:
-    assert workspaceState.version >= 5 && workspaceState.version <= 6;
+    assert workspaceState.version >= 5 && workspaceState.version <= 7;
     json.generate "Package.resolved" {
       version = 1;
       object.pins = map (dep: {
diff --git a/pkgs/development/compilers/swift/swiftpm2nix/swiftpm2nix.sh b/pkgs/development/compilers/swift/swiftpm2nix/swiftpm2nix.sh
index f5f9780aa95d..f3cd55aa83f5 100755
--- a/pkgs/development/compilers/swift/swiftpm2nix/swiftpm2nix.sh
+++ b/pkgs/development/compilers/swift/swiftpm2nix/swiftpm2nix.sh
@@ -13,7 +13,7 @@ if [[ ! -f "$stateFile" ]]; then
 fi
 
 stateVersion="$(jq .version $stateFile)"
-if [[ $stateVersion -lt 5 || $stateVersion -gt 6 ]]; then
+if [[ $stateVersion -lt 5 || $stateVersion -gt 7 ]]; then
   echo >&2 "Unsupported $stateFile version"
   exit 1
 fi
