From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.pynndescent: disable on aarch64-linux
Date: Mon, 03 Mar 2025 07:15:14 +0000
Message-ID: <386620.patch.3f16388e73fd@nixpkgs.nixlore.dev>
In-Reply-To: <386620@nixpkgs.nixlore.dev>
References: <386620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386620/commits/3f16388e73fd5348c482a927cc651d2363657a4f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynndescent/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pynndescent/default.nix b/pkgs/development/python-modules/pynndescent/default.nix
index d0a1efa0addb..74b9773ffb17 100644
--- a/pkgs/development/python-modules/pynndescent/default.nix
+++ b/pkgs/development/python-modules/pynndescent/default.nix
@@ -49,5 +49,10 @@ buildPythonPackage rec {
     changelog = "https://github.com/lmcinnes/pynndescent/releases/tag/release-${version}";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ mic92 ];
+    badPlatforms = [
+      # The majority of tests are crashing:
+      # Fatal Python error: Segmentation fault
+      "aarch64-linux"
+    ];
   };
 }
