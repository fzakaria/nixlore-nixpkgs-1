From: "Lorenz Leutgeb" <lorenz@leutgeb.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lib.warn: Say _evaluation_ warning, like builtins.warn
Date: Wed, 24 Apr 2024 09:19:04 +0000
Message-ID: <306481.patch.4584ea076771@nixpkgs.nixlore.dev>
In-Reply-To: <306481@nixpkgs.nixlore.dev>
References: <306481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306481/commits/4584ea07677102f3d93088fb7b842ef6a91ab433
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/trivial.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index b5c5d325eaad..334d1029a103 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -710,8 +710,8 @@ in {
           # `builtins.warn` requires a string message, so we enforce that in our implementation, so that callers aren't accidentally incompatible with newer Nix versions.
           assert isString msg;
           if mustAbort
-          then builtins.trace "[1;31mwarning: ${msg}[0m" (abort "NIX_ABORT_ON_WARN=true; warnings are treated as unrecoverable errors.")
-          else builtins.trace "[1;31mwarning: ${msg}[0m" v
+          then builtins.trace "[1;31mevaluation warning: ${msg}[0m" (abort "NIX_ABORT_ON_WARN=true; warnings are treated as unrecoverable errors.")
+          else builtins.trace "[1;31mevaluation warning: ${msg}[0m" v
     );
 
   /**
