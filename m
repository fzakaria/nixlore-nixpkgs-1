From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-compute-engine: remove broken boto dependency
Date: Thu, 19 Sep 2024 09:36:04 +0000
Message-ID: <342991.patch.8ebc49b056b1@nixpkgs.nixlore.dev>
In-Reply-To: <342991@nixpkgs.nixlore.dev>
References: <342991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342991/commits/8ebc49b056b1bc48862236bd0725ca1da85d7845
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/google-compute-engine/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/virtualization/google-compute-engine/default.nix b/pkgs/tools/virtualization/google-compute-engine/default.nix
index c980a45bbef2..a745a2e39d56 100644
--- a/pkgs/tools/virtualization/google-compute-engine/default.nix
+++ b/pkgs/tools/virtualization/google-compute-engine/default.nix
@@ -4,7 +4,6 @@
 , bash
 , bashInteractive
 , util-linux
-, boto
 , setuptools
 , distro
 }:
@@ -21,7 +20,7 @@ buildPythonPackage rec {
   };
 
   buildInputs = [ bash ];
-  propagatedBuildInputs = [ boto setuptools distro ];
+  propagatedBuildInputs = [ setuptools distro ];
 
   postPatch = ''
     for file in $(find google_compute_engine -type f); do
