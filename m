From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] ffado: Add comment about Python 3.11 override
Date: Fri, 12 Jul 2024 05:43:01 +0000
Message-ID: <326475.patch.45c85e2b1d6d@nixpkgs.nixlore.dev>
In-Reply-To: <326475@nixpkgs.nixlore.dev>
References: <326475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326475/commits/45c85e2b1d6d3a26b9bc846e0146b1d6f498000c
X-GitHub-Login: dezren39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was introduced in 20001b719e1927d687c4909cf522e64cb93379e1
---
 pkgs/os-specific/linux/ffado/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/ffado/default.nix b/pkgs/os-specific/linux/ffado/default.nix
index 34bb094bfae8..207e0a6fe30d 100644
--- a/pkgs/os-specific/linux/ffado/default.nix
+++ b/pkgs/os-specific/linux/ffado/default.nix
@@ -55,7 +55,10 @@ mkDerivation rec {
 
   nativeBuildInputs =
     [
-      (scons.override { python3Packages = python311.pkgs; })
+      (scons.override {
+        # SConstruct script depends on distutils removed in Python 3.12
+        python3Packages = python311.pkgs;
+      })
       pkg-config
       which
     ]
