From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cyclonedx-gomod: refactor
Date: Sun, 07 Apr 2024 01:23:00 +0000
Message-ID: <302227.patch.bb9810731bd5@nixpkgs.nixlore.dev>
In-Reply-To: <302227@nixpkgs.nixlore.dev>
References: <302227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302227/commits/bb9810731bd5a6f693e6aa3d2cc9b4859d249224
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/cyclonedx-gomod/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/cyclonedx-gomod/default.nix b/pkgs/tools/security/cyclonedx-gomod/default.nix
index 612dc28387d5..48e07aff522b 100644
--- a/pkgs/tools/security/cyclonedx-gomod/default.nix
+++ b/pkgs/tools/security/cyclonedx-gomod/default.nix
@@ -9,13 +9,18 @@ buildGoModule rec {
 
   src = fetchFromGitHub {
     owner = "CycloneDX";
-    repo = pname;
-    rev = "v${version}";
+    repo = "cyclonedx-gomod";
+    rev = "refs/tags/v${version}";
     hash = "sha256-RM8ZH1mO+72ptoU7YKXlCZAyDhYZ7MFXyDYrqBQwsDI=";
   };
 
   vendorHash = "sha256-1ibMneSOYs5C6Ul8m/rVXVFBJHZrH1D5eWRwVVJ6a+A=";
 
+  ldflags = [
+    "-w"
+    "-s"
+  ];
+
   # Tests require network access and cyclonedx executable
   doCheck = false;
 
