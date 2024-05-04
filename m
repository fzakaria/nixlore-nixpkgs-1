From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] ceph: fix build of overridden pyopenssl
Date: Sat, 04 May 2024 00:45:02 +0000
Message-ID: <308928.patch.0fd185959674@nixpkgs.nixlore.dev>
In-Reply-To: <308928@nixpkgs.nixlore.dev>
References: <308928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308928/commits/0fd185959674e5a330c4bba5eee917388d0ebdb3
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(but some other deps are still failing)
---
 pkgs/tools/filesystems/ceph/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
index 6b01e22f6169..a460445f5ac9 100644
--- a/pkgs/tools/filesystems/ceph/default.nix
+++ b/pkgs/tools/filesystems/ceph/default.nix
@@ -242,6 +242,9 @@ let
         disabledTests = old.disabledTests or [ ] ++ [
           "test_export_md5_digest"
         ];
+        propagatedBuildInputs = old.propagatedBuildInputs or [ ] ++ [
+          self.flaky
+        ];
       });
 
       # Ceph does not support `kubernetes` >= 19, see:
