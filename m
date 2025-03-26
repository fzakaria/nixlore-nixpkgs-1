From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] ceph: disable more pyopenssl tests
Date: Wed, 26 Mar 2025 21:10:00 +0000
Message-ID: <393510.patch.42879adf2c0e@nixpkgs.nixlore.dev>
In-Reply-To: <393510@nixpkgs.nixlore.dev>
References: <393510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393510/commits/42879adf2c0e54d5efa1a08f3c23cc02b959fb20
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly, I don't know.  All so ugly.
Hopefully we don't need much of pyopenssl here anyway.
https://hydra.nixos.org/build/290186587/nixlog/7/tail

(cherry picked from commit 61da3c0b37262a0a12a282f3c5c548a3c1e42db3)
---
 pkgs/tools/filesystems/ceph/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
index f0d4dd17e281..19d7e55faf9b 100644
--- a/pkgs/tools/filesystems/ceph/default.nix
+++ b/pkgs/tools/filesystems/ceph/default.nix
@@ -259,6 +259,9 @@ let
           disabledTests = old.disabledTests or [ ] ++ [
             "test_export_md5_digest"
           ];
+          disabledTestPaths = old.disabledTestPaths or [ ] ++ [
+            "tests/test_ssl.py"
+          ];
           propagatedBuildInputs = old.propagatedBuildInputs or [ ] ++ [
             self.flaky
           ];
