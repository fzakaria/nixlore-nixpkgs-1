From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/34] refurb: Make python module in python3Packages
Date: Sat, 09 Nov 2024 20:02:24 +0000
Message-ID: <354836.patch.49cd226ae61c@nixpkgs.nixlore.dev>
In-Reply-To: <354836@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836/commits/49cd226ae61cdfa5a09c245b9f65b7b328edd78f
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cd299e6d1e9a..a11a81b3c11f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13920,6 +13920,10 @@ self: super: with self; {
 
   refoss-ha = callPackage ../development/python-modules/refoss-ha { };
 
+  refurb = toPythonModule (pkgs.refurb.override {
+    python3Packages = self;
+  });
+
   regenmaschine = callPackage ../development/python-modules/regenmaschine { };
 
   regex = callPackage ../development/python-modules/regex { };
