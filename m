From: "Philipp Schuster" <phip1611@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib: use ansi module in trivial.warn
Date: Mon, 13 Nov 2023 10:39:40 +0000
Message-ID: <267189.patch.b0b4ebed9f3b@nixpkgs.nixlore.dev>
In-Reply-To: <267189@nixpkgs.nixlore.dev>
References: <267189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267189/commits/b0b4ebed9f3baafcca6ff0b30bd9fde3a24b32db
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/trivial.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index 2364002668a9..be36a81c08be 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -790,11 +790,11 @@ in
       # `builtins.warn` requires a string message, so we enforce that in our implementation, so that callers aren't accidentally incompatible with newer Nix versions.
       assert isString msg;
       if mustAbort then
-        builtins.trace "[1;31mevaluation warning:[0m ${msg}" (
+        builtins.trace "${lib.ansi.stylizeError "evaluation warning:"} ${msg}" (
           abort "NIX_ABORT_ON_WARN=true; warnings are treated as unrecoverable errors."
         )
       else
-        builtins.trace "[1;35mevaluation warning:[0m ${msg}" v
+        builtins.trace "${lib.ansi.stylizeError "evaluation warning:"} ${msg}" v
     );
 
   /**
