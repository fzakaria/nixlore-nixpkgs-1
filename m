From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ansible_2_16: fix build
Date: Wed, 12 Feb 2025 19:17:46 +0000
Message-ID: <381523.patch.a4a3b20f2090@nixpkgs.nixlore.dev>
In-Reply-To: <381523@nixpkgs.nixlore.dev>
References: <381523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381523/commits/a4a3b20f20909ef755139541b7d9609db8aa6ef0
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the setuptools version restriction doesn't exist in 2_16
removed patch as it breaks the build
---
 pkgs/top-level/all-packages.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 78a1272fc905..133f5159410b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7465,6 +7465,13 @@ with pkgs;
       inherit version;
       hash = "sha256-WeSqQO1azbTvm789BYkY//k/ZqFJNz2BWciilgRBC9o=";
     };
+
+    postPatch = ''
+      substituteInPlace lib/ansible/executor/task_executor.py \
+        --replace "[python," "["
+
+      patchShebangs --build packaging/cli-doc/build.py
+    '';
   }));
 
   ansible-builder = with python3Packages; toPythonApplication ansible-builder;
