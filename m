From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildbot: python3Packages.service-identity: 24.1.0 -> 24.2.0
Date: Sun, 05 Jan 2025 08:44:30 +0000
Message-ID: <371083.patch.7f9857f4bdb8@nixpkgs.nixlore.dev>
In-Reply-To: <371083@nixpkgs.nixlore.dev>
References: <371083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371083/commits/7f9857f4bdb84f223cf97029dcfe33887e2f5b19
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../continuous-integration/buildbot/default.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/continuous-integration/buildbot/default.nix b/pkgs/development/tools/continuous-integration/buildbot/default.nix
index 6a5da56092d8..fc0ab09fd0a4 100644
--- a/pkgs/development/tools/continuous-integration/buildbot/default.nix
+++ b/pkgs/development/tools/continuous-integration/buildbot/default.nix
@@ -3,10 +3,25 @@
   newScope,
   python3,
   recurseIntoAttrs,
+  fetchFromGitHub,
 }:
 # Take packages from self first, then python.pkgs (and secondarily pkgs)
 lib.makeScope (self: newScope (self.python.pkgs // self)) (self: {
-  python = python3;
+  python = python3.override {
+    self = self.python;
+    packageOverrides = self: super: {
+      service-identity = super.service-identity.overridePythonAttrs (oldAttrs: {
+        version = "24.2.0";
+        src = fetchFromGitHub {
+          owner = "pyca";
+          repo = "service-identity";
+          tag = "24.2.0";
+          hash = "sha256-onxCUWqGVeenLqB5lpUpj3jjxTM61ogXCQOGnDnClT4=";
+        };
+        checkInputs = [ super.pyopenssl ];
+      });
+    };
+  };
 
   buildbot-pkg = self.callPackage ./pkg.nix { };
 
