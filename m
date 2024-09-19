From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildenv: don't pass null paths to writeClosure
Date: Thu, 19 Sep 2024 20:10:27 +0000
Message-ID: <343109.patch.f32ec5e6d71f@nixpkgs.nixlore.dev>
In-Reply-To: <343109@nixpkgs.nixlore.dev>
References: <343109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343109/commits/f32ec5e6d71f435ec47ad62cf275727a46c092a6
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/buildenv/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
index 8f4fad883253..5183a358ce70 100644
--- a/pkgs/build-support/buildenv/default.nix
+++ b/pkgs/build-support/buildenv/default.nix
@@ -69,7 +69,11 @@ let
     priority = drv.meta.priority or lib.meta.defaultPriority;
   }) paths;
 
-  pathsForClosure = lib.flatten (map (p: p.paths) chosenOutputs);
+  pathsForClosure = lib.pipe chosenOutputs [
+    (map (p: p.paths))
+    lib.flatten
+    (lib.remove null)
+  ];
 in runCommand name
   rec {
     inherit manifest ignoreCollisions checkCollisionContents passthru
