From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] licenses: add confluent community license
Date: Fri, 03 Jan 2025 18:06:20 +0000
Message-ID: <370685.patch.b31a9261f23d@nixpkgs.nixlore.dev>
In-Reply-To: <370685@nixpkgs.nixlore.dev>
References: <370685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370685/commits/b31a9261f23d0173b493c3a3e888cafbb281fe9d
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix                          | 7 +++++++
 pkgs/by-name/co/confluent-cli/package.nix | 2 +-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 44eca35b919b..82eb44784c8c 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -445,6 +445,13 @@ lib.mapAttrs mkLicense ({
     faircode = true;
   };
 
+  confluent-community = {
+    fullName = "Confluent Community License";
+    url = "https://www.confluent.io/confluent-community-license";
+    free = false;
+    faircode = true;
+  };
+
   cpl10 = {
     spdxId = "CPL-1.0";
     fullName = "Common Public License 1.0";
diff --git a/pkgs/by-name/co/confluent-cli/package.nix b/pkgs/by-name/co/confluent-cli/package.nix
index 9358210fb256..a41d7a12cc37 100644
--- a/pkgs/by-name/co/confluent-cli/package.nix
+++ b/pkgs/by-name/co/confluent-cli/package.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
     description = "Confluent CLI";
     homepage = "https://docs.confluent.io/confluent-cli/current/overview.html";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.unfree;
+    license = licenses.confluent-community;
     maintainers = with maintainers; [
       rguevara84
       autophagy
