From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313FreeThreading: init
Date: Sun, 14 Jul 2024 10:36:38 +0000
Message-ID: <327072.patch.4e65f7cfc90b@nixpkgs.nixlore.dev>
In-Reply-To: <327072@nixpkgs.nixlore.dev>
References: <327072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327072/commits/4e65f7cfc90b5f3a632746cfc5db93bedc507306
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expose a free-threading/GIL-free top-level attribute for Python 3.13.

https://py-free-threading.github.io
(cherry picked from commit cdad47b9eca34f7f5acbd83d5f86ecad26d25fc3)
---
 pkgs/top-level/all-packages.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fab95335fe63..51d3f3925927 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17467,6 +17467,12 @@ with pkgs;
     x11Support = true;
   };
 
+  # https://py-free-threading.github.io
+  python313FreeThreading = python313.override {
+    pythonAttr = "python313FreeThreading";
+    enableGIL = false;
+  };
+
   pythonInterpreters = callPackage ./../development/interpreters/python { };
   inherit (pythonInterpreters) python27 python39 python310 python311 python312 python313 python3Minimal pypy27 pypy310 pypy39 rustpython;
 
