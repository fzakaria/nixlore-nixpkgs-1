From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] alice-lg: add updateScript
Date: Sun, 20 Oct 2024 14:42:09 +0000
Message-ID: <350031.patch.a7dfd9f1dc01@nixpkgs.nixlore.dev>
In-Reply-To: <350031@nixpkgs.nixlore.dev>
References: <350031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350031/commits/a7dfd9f1dc018dc5126fbb0690ee8f64686d79dc
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alice-lg/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/alice-lg/package.nix b/pkgs/by-name/al/alice-lg/package.nix
index da96bcc87b30..500f41f39082 100644
--- a/pkgs/by-name/al/alice-lg/package.nix
+++ b/pkgs/by-name/al/alice-lg/package.nix
@@ -4,6 +4,7 @@
   buildGoModule,
   fetchYarnDeps,
   stdenv,
+  gitUpdater,
   yarn,
   nodejs,
   nixosTests,
@@ -80,7 +81,10 @@ buildGoModule rec {
   subPackages = [ "cmd/alice-lg" ];
   doCheck = false;
 
-  passthru.tests = nixosTests.alice-lg;
+  passthru = {
+    tests = nixosTests.alice-lg;
+    updateScript = gitUpdater { };
+  };
 
   meta = {
     homepage = "https://github.com/alice-lg/alice-lg";
