From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] cc-wrapper: set libcxx_solib using libcxx rather than libcxx_args
Date: Sat, 20 Jan 2024 04:51:46 +0000
Message-ID: <282221.patch.a8d6548c5076@nixpkgs.nixlore.dev>
In-Reply-To: <282221@nixpkgs.nixlore.dev>
References: <282221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282221/commits/a8d6548c50764d1866e4697c5d4bc40a7002f6cb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 0ba592335f2f..3911481c3350 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -118,7 +118,7 @@ let
     else null;
 
   # Analogously to cc_solib
-  libcxx_solib = "${lib.getLib libcxx_args}/lib";
+  libcxx_solib = "${lib.getLib libcxx}/lib";
 
   # The following two functions, `isGccArchSupported` and
   # `isGccTuneSupported`, only handle those situations where a flag
