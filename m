From: "Robert Hensing" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] lib.warn: Fix color
Date: Wed, 24 Apr 2024 09:19:05 +0000
Message-ID: <306481.patch.f621ab9204a8@nixpkgs.nixlore.dev>
In-Reply-To: <306481@nixpkgs.nixlore.dev>
References: <306481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306481/commits/f621ab9204a8615c626cd611d8467a8a24d33837
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 lib/trivial.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index 334d1029a103..9db1bfa66682 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -711,7 +711,7 @@ in {
           assert isString msg;
           if mustAbort
           then builtins.trace "[1;31mevaluation warning: ${msg}[0m" (abort "NIX_ABORT_ON_WARN=true; warnings are treated as unrecoverable errors.")
-          else builtins.trace "[1;31mevaluation warning: ${msg}[0m" v
+          else builtins.trace "[1;35mevaluation warning: ${msg}[0m" v
     );
 
   /**
