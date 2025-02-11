From: =?utf-8?q?L=C3=A1szl=C3=B3_Vask=C3=B3?= <1771332+vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] unblob: disable tests which are incompatible with ubi_reader 0.8.10
Date: Tue, 11 Feb 2025 16:05:17 +0000
Message-ID: <381211.patch.686715f58567@nixpkgs.nixlore.dev>
In-Reply-To: <381211@nixpkgs.nixlore.dev>
References: <381211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381211/commits/686715f585670c595c416fff22fa181fa6f30d64
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test assets have to be updated upstream to match the behavior of
current ubi_reader.

Should be reverted on next unblob release.
---
 pkgs/by-name/un/unblob/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/un/unblob/package.nix b/pkgs/by-name/un/unblob/package.nix
index c434a93e4a86..9aeb56efc937 100644
--- a/pkgs/by-name/un/unblob/package.nix
+++ b/pkgs/by-name/un/unblob/package.nix
@@ -110,6 +110,13 @@ python3.pkgs.buildPythonApplication rec {
       disabled = [
         # https://github.com/tytso/e2fsprogs/issues/152
         "test_all_handlers[filesystem.extfs]"
+
+        # Should be dropped after upgrading to next version
+        # Needs https://github.com/onekey-sec/unblob/pull/1128/commits/c6af67f0c6f32fa01d7abbf495eb0293e9184438
+        # Unfortunately patches touching LFS stored assets cannot be applied
+        "test_all_handlers[filesystem.ubi.ubi]"
+        "test_all_handlers[archive.dlink.encrpted_img]"
+        "test_all_handlers[archive.dlink.shrs]"
       ];
     in
     [
