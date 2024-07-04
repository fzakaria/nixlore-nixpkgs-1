From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tests.cuda.cudaPackages: remove __attrsFailEvaluation since the attrset evaluates
Date: Thu, 04 Jul 2024 22:02:44 +0000
Message-ID: <324685.patch.31e3a945dbe5@nixpkgs.nixlore.dev>
In-Reply-To: <324685@nixpkgs.nixlore.dev>
References: <324685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324685/commits/31e3a945dbe568432e59379cac42ec997674f7fd
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/cuda/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/test/cuda/default.nix b/pkgs/test/cuda/default.nix
index b463da7c55c5..b6d9ec4294c0 100644
--- a/pkgs/test/cuda/default.nix
+++ b/pkgs/test/cuda/default.nix
@@ -42,7 +42,6 @@ in
     _: ps:
     lib.pipe ps [
       (lib.filterAttrs isTest)
-      (as: as // { __attrsFailEvaluation = true; })
       recurseIntoAttrs
     ]
   ))
