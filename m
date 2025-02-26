From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] responder: 3.1.4.0 -> 3.1.5.0
Date: Wed, 26 Feb 2025 13:41:24 +0000
Message-ID: <385258.patch.91a7dbaad3fe@nixpkgs.nixlore.dev>
In-Reply-To: <385258@nixpkgs.nixlore.dev>
References: <385258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385258/commits/91a7dbaad3fef54378737ac7f9dda8b06b508434
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/responder/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/re/responder/package.nix b/pkgs/by-name/re/responder/package.nix
index d1b2ec9cad11..20654c9187ec 100644
--- a/pkgs/by-name/re/responder/package.nix
+++ b/pkgs/by-name/re/responder/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "responder";
-  version = "3.1.4.0";
+  version = "3.1.5.0";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "lgandx";
     repo = "Responder";
     tag = "v${version}";
-    hash = "sha256-BVSA/ZhpGz6UGyDRJUc4nlRJZ1/Y7er1vVOI+IbIqGk=";
+    hash = "sha256-iFNdGHe31TnYmC931kdO0vbliqhpsht97bDteZi4kdw=";
   };
 
   nativeBuildInputs = [
@@ -37,21 +37,21 @@ python3.pkgs.buildPythonApplication rec {
       --run "mkdir -p /tmp/Responder"
 
     substituteInPlace $out/share/Responder/Responder.conf \
-      --replace "Responder-Session.log" "/tmp/Responder/Responder-Session.log" \
-      --replace "Poisoners-Session.log" "/tmp/Responder/Poisoners-Session.log" \
-      --replace "Analyzer-Session.log" "/tmp/Responder/Analyzer-Session" \
-      --replace "Config-Responder.log" "/tmp/Responder/Config-Responder.log" \
-      --replace "Responder.db" "/tmp/Responder/Responder.db"
+      --replace-fail "Responder-Session.log" "/tmp/Responder/Responder-Session.log" \
+      --replace-fail "Poisoners-Session.log" "/tmp/Responder/Poisoners-Session.log" \
+      --replace-fail "Analyzer-Session.log" "/tmp/Responder/Analyzer-Session" \
+      --replace-fail "Config-Responder.log" "/tmp/Responder/Config-Responder.log" \
+      --replace-fail "Responder.db" "/tmp/Responder/Responder.db"
 
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "LLMNR, NBT-NS and MDNS poisoner, with built-in HTTP/SMB/MSSQL/FTP/LDAP rogue authentication server";
     mainProgram = "responder";
     homepage = "https://github.com/lgandx/Responder";
     changelog = "https://github.com/lgandx/Responder/blob/master/CHANGELOG.md";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ fab ];
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
   };
 }
