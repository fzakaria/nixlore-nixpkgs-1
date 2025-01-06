From: "4ever2" <3417013+4ever2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_coqPackages.ssprove:_0.2.2_=E2=86=92_0.2.3?=
Date: Mon, 06 Jan 2025 14:09:02 +0000
Message-ID: <371452.patch.98b96ce3fc75@nixpkgs.nixlore.dev>
In-Reply-To: <371452@nixpkgs.nixlore.dev>
References: <371452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371452/commits/98b96ce3fc752e8a68d32f19d3327dbdde98375a
X-GitHub-Login: 4ever2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/ssprove/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/coq-modules/ssprove/default.nix b/pkgs/development/coq-modules/ssprove/default.nix
index c0e5b0bf8c57..ca181478fedb 100644
--- a/pkgs/development/coq-modules/ssprove/default.nix
+++ b/pkgs/development/coq-modules/ssprove/default.nix
@@ -21,6 +21,13 @@
     lib.switch
       [ coq.coq-version mathcomp-ssreflect.version ]
       [
+        {
+          cases = [
+            (range "8.18" "8.20")
+            "2.3.0"
+          ];
+          out = "0.2.3";
+        }
         {
           cases = [
             (range "8.18" "8.20")
@@ -47,6 +54,7 @@
 
   releaseRev = v: "v${v}";
 
+  release."0.2.3".sha256 = "sha256-Y3dmNIF36IuIgrVILteofOv8e5awKfq93S4YN7enswI=";
   release."0.2.2".sha256 = "sha256-tBF8equJd6hKZojpe+v9h6Tg9xEnMTVFgOYK7ZnMfxk=";
   release."0.2.1".sha256 = "sha256-X00q5QFxdcGWeNqOV/PLTOqQyyfqFEinbGUTO7q8bC4=";
   release."0.2.0".sha256 = "sha256-GDkWH0LUsW165vAUoYC5of9ndr0MbfBtmrPhsJVXi3o=";
