From: "Joseph Lozano" <joseph@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update beam-packages.nix
Date: Mon, 03 Jun 2024 03:35:46 +0000
Message-ID: <316795.patch.ad9765fe83bc@nixpkgs.nixlore.dev>
In-Reply-To: <316795@nixpkgs.nixlore.dev>
References: <316795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316795/commits/ad9765fe83bcf78b69f27bdc7f2406dbd32e0cac
X-GitHub-Login: joseph-lozano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/beam-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
index 2eba6dc4ea7d..eeae068f5424 100644
--- a/pkgs/top-level/beam-packages.nix
+++ b/pkgs/top-level/beam-packages.nix
@@ -17,7 +17,7 @@ in
 {
   beamLib = callPackage ../development/beam-modules/lib.nix { };
 
-  latestVersion = "erlang_25";
+  latestVersion = "erlang_27";
 
   # Each
   interpreters = {
@@ -94,6 +94,7 @@ in
   packages = {
     erlang = self.packages.${self.latestVersion};
 
+    erlang_27 = self.packagesWith self.interpreters.erlang_27;
     erlang_26 = self.packagesWith self.interpreters.erlang_26;
     erlang_25 = self.packagesWith self.interpreters.erlang_25;
     erlang_24 = self.packagesWith self.interpreters.erlang_24;
