From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lib.warn: Remove color from the message itself
Date: Wed, 24 Apr 2024 09:19:06 +0000
Message-ID: <306481.patch.7d4a9a577296@nixpkgs.nixlore.dev>
In-Reply-To: <306481@nixpkgs.nixlore.dev>
References: <306481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306481/commits/7d4a9a5772966bf10f31c6dc51ff7cfa1c8ce02f
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This aligns with Nix and makes it more readable.
The prefix still stands out.
---
 lib/trivial.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index 9db1bfa66682..4e9ec8cfbab4 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -710,8 +710,8 @@ in {
           # `builtins.warn` requires a string message, so we enforce that in our implementation, so that callers aren't accidentally incompatible with newer Nix versions.
           assert isString msg;
           if mustAbort
-          then builtins.trace "[1;31mevaluation warning: ${msg}[0m" (abort "NIX_ABORT_ON_WARN=true; warnings are treated as unrecoverable errors.")
-          else builtins.trace "[1;35mevaluation warning: ${msg}[0m" v
+          then builtins.trace "[1;31mevaluation warning:[0m ${msg}" (abort "NIX_ABORT_ON_WARN=true; warnings are treated as unrecoverable errors.")
+          else builtins.trace "[1;35mevaluation warning:[0m ${msg}" v
     );
 
   /**
