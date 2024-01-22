From: "Christoph Becker" <mail@ch-becker.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] insync: 3.8.6.50504 -> 3.8.7.50507
Date: Mon, 22 Jan 2024 11:20:10 +0000
Message-ID: <282870.patch.a867b1df05fd@nixpkgs.nixlore.dev>
In-Reply-To: <282870@nixpkgs.nixlore.dev>
References: <282870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282870/commits/a867b1df05fd471192e20ca35c4f309cf063cdf2
X-GitHub-Login: tuergeist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/insync/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/insync/default.nix b/pkgs/applications/networking/insync/default.nix
index 844b8648d6c8..43b8a4476cd7 100644
--- a/pkgs/applications/networking/insync/default.nix
+++ b/pkgs/applications/networking/insync/default.nix
@@ -16,7 +16,7 @@
 
 let
   pname = "insync";
-  version = "3.8.6.50504";
+  version = "3.8.7.50507";
   meta = with lib; {
     platforms = ["x86_64-linux"];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
@@ -47,7 +47,8 @@ let
     src = fetchurl {
       # Find a binary from https://www.insynchq.com/downloads/linux#ubuntu.
       url = "https://cdn.insynchq.com/builds/linux/insync_${version}-lunar_amd64.deb";
-      sha256 = "sha256-BxTFtQ1rAsOuhKnH5vsl3zkM7WOd+vjA4LKZGxl4jk0=";
+      sha256 = "sha256-Fu3tmnYhcm6xIEnkTtpmMJmEgIUnZdLsAtmIktWdrRs=";
+      #sha256 = lib.fakeSha256;
     };
 
     buildInputs = [
@@ -124,3 +125,4 @@ in buildFHSEnvBubblewrap {
   # Since "insync start" command starts a daemon, this daemon should die with it.
   dieWithParent = false;
 }
+
