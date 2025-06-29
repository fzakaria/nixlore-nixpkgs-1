From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gotify-server: modernize
Date: Sun, 29 Jun 2025 17:39:39 +0000
Message-ID: <421071.patch.ccfe83071390@nixpkgs.nixlore.dev>
In-Reply-To: <421071@nixpkgs.nixlore.dev>
References: <421071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421071/commits/ccfe830713908b04d7136dcc400a2b85818cddd6
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use finalAttrs.
- Add missing ldflags https://github.com/gotify/server/blob/v2.6.3/.github/workflows/build.yml#L33.
---
 pkgs/by-name/go/gotify-server/package.nix | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/go/gotify-server/package.nix b/pkgs/by-name/go/gotify-server/package.nix
index 9ffe22d027f6..70d5cea80d41 100644
--- a/pkgs/by-name/go/gotify-server/package.nix
+++ b/pkgs/by-name/go/gotify-server/package.nix
@@ -8,19 +8,20 @@
   nix-update-script,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "gotify-server";
   version = "2.6.3";
 
   src = fetchFromGitHub {
     owner = "gotify";
     repo = "server";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-9vIReA29dWf3QwUYEW8JhzF9o74JZqG4zGobgI+gIWE=";
   };
 
   vendorHash = "sha256-rs6EfnJT6Jgif2TR5u5Tp5/Ozn+4uhSapksyKFnQiCo=";
 
+  # No test
   doCheck = false;
 
   buildInputs = [
@@ -39,7 +40,7 @@ buildGoModule rec {
   passthru = {
     # For nix-update to detect the location of this attribute from this
     # derivation.
-    inherit (ui) offlineCache;
+    inherit (finalAttrs.ui) offlineCache;
     updateScript = nix-update-script { };
     tests = {
       nixos = nixosTests.gotify-server;
@@ -50,16 +51,21 @@ buildGoModule rec {
   # produce binaries which panic when executed and are not interesting at all
   subPackages = [ "." ];
 
+  # Based on LD_FLAGS in upstream's .github/workflows/build.yml:
+  # https://github.com/gotify/server/blob/v2.6.3/.github/workflows/build.yml#L33
   ldflags = [
-    "-X main.Version=${version}"
+    "-s"
+    "-X main.Version=${finalAttrs.version}"
     "-X main.Mode=prod"
+    "-X main.Commit=refs/tags/v${finalAttrs.version}"
+    "-X main.BuildDate=unknown"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Simple server for sending and receiving messages in real-time per WebSocket";
     homepage = "https://gotify.net";
-    license = licenses.mit;
-    maintainers = with maintainers; [ doronbehar ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ doronbehar ];
     mainProgram = "server";
   };
-}
+})
