From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.mdtraj: fix runtime error and support python3.12
Date: Mon, 06 May 2024 09:35:48 +0000
Message-ID: <309076.c2095565052@nixpkgs.nixlore.dev>
In-Reply-To: <309076@nixpkgs.nixlore.dev>
References: <309076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309076#issuecomment-2095565052
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The SSE detection fails with python-3.12. However, the SSE intrinsics are not turned off properly in this case.
The following patch rectifies the problem.

```
diff --git a/basesetup.py b/basesetup.py
index 54dd009e..9ff6ed76 100644
--- a/basesetup.py
+++ b/basesetup.py
@@ -32,6 +32,7 @@ class CompilerDetection(object):
 
     def __init__(self, disable_openmp):
         self.disable_openmp = disable_openmp
+        self.disable_intrinsics = True
         self._is_initialized = False
 
     def initialize(self):
@@ -76,7 +77,7 @@ class CompilerDetection(object):
         if os.environ.get('MDTRAJ_BUILD_DISABLE_INTRINSICS') == "1":
             self.disable_intrinsics = True
             print("Env var MDTRAJ_BUILD_DISABLE_INTRINSICS set")
-        else:
+        elif (self.sse2_enabled or self.neon_enabled):
             self.disable_intrinsics = False
 

```
