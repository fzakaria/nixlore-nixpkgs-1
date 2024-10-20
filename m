From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] alice-lg: avoid 'with lib' usage
Date: Sun, 20 Oct 2024 14:42:07 +0000
Message-ID: <350031.patch.a24980521229@nixpkgs.nixlore.dev>
In-Reply-To: <350031@nixpkgs.nixlore.dev>
References: <350031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350031/commits/a24980521229f4e53a746bbfd526ea4af30cdc49
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/alice-lg/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/alice-lg/default.nix b/pkgs/servers/alice-lg/default.nix
index 8d91f488f479..da96bcc87b30 100644
--- a/pkgs/servers/alice-lg/default.nix
+++ b/pkgs/servers/alice-lg/default.nix
@@ -38,6 +38,7 @@ buildGoModule rec {
       yarn
       fixup-yarn-lock
     ];
+
     configurePhase = ''
       runHook preConfigure
 
@@ -81,12 +82,12 @@ buildGoModule rec {
 
   passthru.tests = nixosTests.alice-lg;
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/alice-lg/alice-lg";
     description = "Looking-glass for BGP sessions";
     changelog = "https://github.com/alice-lg/alice-lg/blob/main/CHANGELOG.md";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ stv0g ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ stv0g ];
     mainProgram = "alice-lg";
   };
 }
