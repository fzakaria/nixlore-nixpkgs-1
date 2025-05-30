From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 69/74] cpm-cmake, libevents: point TODO comments at the real open PRs
Date: Fri, 30 May 2025 07:00:28 +0000
Message-ID: <412266.patch.8b443f5b897f@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/8b443f5b897f74586d0aa9e9aca68eb71d23f2c1
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both fixes have real draft PRs open upstream now
(cpm-cmake/CPM.cmake#721, mavlink/libevents#18) - link them instead of
the generic "TODO: Upstream" left over from before those existed.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 pkgs/by-name/cp/cpm-cmake/package.nix | 2 +-
 pkgs/by-name/li/libevents/package.nix | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cp/cpm-cmake/package.nix b/pkgs/by-name/cp/cpm-cmake/package.nix
index 302435434380..e3db93555576 100644
--- a/pkgs/by-name/cp/cpm-cmake/package.nix
+++ b/pkgs/by-name/cp/cpm-cmake/package.nix
@@ -28,7 +28,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     # distinguishing "found on the system" from "built by CPM") sees it as
     # unset even though CPM did find and use the real package. Confirmed
     # against upstream's latest release (v0.43.2); not specific to this
-    # nixpkgs packaging. TODO: Upstream.
+    # nixpkgs packaging. Upstream PR: https://github.com/cpm-cmake/CPM.cmake/pull/721
     ./forward-found-variable.patch
   ];
 
diff --git a/pkgs/by-name/li/libevents/package.nix b/pkgs/by-name/li/libevents/package.nix
index 10eafe52288f..ab3993fb8331 100644
--- a/pkgs/by-name/li/libevents/package.nix
+++ b/pkgs/by-name/li/libevents/package.nix
@@ -28,7 +28,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Upstream installs common/, parse/ and protocol/ but not generated/, even
   # though that header is part of the library's public API (consumers are
-  # expected to vendor the checkout directly). TODO: Upstream.
+  # expected to vendor the checkout directly). Upstream PR:
+  # https://github.com/mavlink/libevents/pull/18
   patches = [ ./install-generated-header.patch ];
 
   cmakeFlags = [
