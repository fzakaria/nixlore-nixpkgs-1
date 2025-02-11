From: "James Atkins" <james@jamesatkins.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildFHSEnv: bind /nix as read-write
Date: Tue, 11 Feb 2025 00:52:09 +0000
Message-ID: <381032.patch.1c2f64121d33@nixpkgs.nixlore.dev>
In-Reply-To: <381032@nixpkgs.nixlore.dev>
References: <381032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381032/commits/1c2f64121d33636c0cfe07e67400d5b70581ba77
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required for running a proprietary installer that requires an FHS environment.
Fixes #239017.
---
 pkgs/build-support/build-fhsenv-bubblewrap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
index c204628d1668..ded60ce596cd 100644
--- a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
@@ -287,7 +287,7 @@ let
         ${optionalString unshareUts "--unshare-uts"}
         ${optionalString unshareCgroup "--unshare-cgroup"}
         ${optionalString dieWithParent "--die-with-parent"}
-        --ro-bind /nix /nix
+        --bind /nix /nix
         ${optionalString privateTmp "--tmpfs /tmp"}
         # Our glibc will look for the cache in its own path in `/nix/store`.
         # As such, we need a cache to exist there, because pressure-vessel
