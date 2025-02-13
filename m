From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reversal-icon-theme: temporarily set dontCheckForBrokenSymlinks
Date: Thu, 13 Feb 2025 00:49:48 +0000
Message-ID: <381612.patch.cdea5670aa78@nixpkgs.nixlore.dev>
In-Reply-To: <381612@nixpkgs.nixlore.dev>
References: <381612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381612/commits/cdea5670aa783cd5f68ac527745efb7c9bbd1ee5
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reversal-icon-theme/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/re/reversal-icon-theme/package.nix b/pkgs/by-name/re/reversal-icon-theme/package.nix
index c56104e4c288..c7e445851e60 100644
--- a/pkgs/by-name/re/reversal-icon-theme/package.nix
+++ b/pkgs/by-name/re/reversal-icon-theme/package.nix
@@ -60,6 +60,9 @@ lib.checkListOfEnum "${pname}: color variants"
     dontPatchELF = true;
     dontRewriteSymlinks = true;
 
+    # FIXME: https://github.com/yeyushengfan258/Reversal-icon-theme/issues/108
+    dontCheckForBrokenSymlinks = true;
+
     postPatch = ''
       patchShebangs install.sh
     '';
