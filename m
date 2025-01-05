From: "sanana" <umutinanerdogan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] bash: implement workarounds for static cross compilation to mlibc
Date: Sun, 05 Jan 2025 09:47:52 +0000
Message-ID: <371092.patch.467b14d8de4f@nixpkgs.nixlore.dev>
In-Reply-To: <371092@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092/commits/467b14d8de4f553bac1343beb6d00bdbe9a9a200
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/bash/5.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index 07726320556e..b14fbb50d0b3 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -115,11 +115,17 @@ lib.warnIf (withDocs != null)
       "bash_cv_getcwd_malloc=yes"
       # This check cannot be performed when cross compiling. The "yes"
       # default is fine for static linking on Linux (weak symbols?) but
-      # not with BSDs, when it does clash with the regular `getenv`.
+      # not with BSDs or mlibc targets, when it does clash with the regular
+      # `getenv`.
       "bash_cv_getenv_redef=${
-        lib.boolToYesNo (!(with stdenv.hostPlatform; isStatic && (isOpenBSD || isFreeBSD)))
+        lib.boolToYesNo (!(with stdenv.hostPlatform; isStatic && (isOpenBSD || isFreeBSD || isMlibc)))
       }"
     ]
+    ++ lib.optionals stdenv.hostPlatform.isMlibc [
+      # This check fails when cross compiling, and strchrnul cannot be
+      # replaced on mlibc targets because it isn't a weak symbol.
+      "bash_cv_func_strchrnul_works=yes"
+    ]
     ++ lib.optionals stdenv.hostPlatform.isCygwin [
       "bash_cv_dev_stdin=present"
       "bash_cv_dev_fd=standard"
