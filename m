From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimix-icon-theme: : temporarily set dontCheckForBrokenSymlinks
Date: Mon, 10 Feb 2025 10:25:51 +0000
Message-ID: <380861.patch.25f3e3413b82@nixpkgs.nixlore.dev>
In-Reply-To: <380861@nixpkgs.nixlore.dev>
References: <380861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380861/commits/25f3e3413b8244e57989ff6dd00627e084866563
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vimix-icon-theme/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/vi/vimix-icon-theme/package.nix b/pkgs/by-name/vi/vimix-icon-theme/package.nix
index 9c0e0d9b9f7f..8f17206cf3e9 100644
--- a/pkgs/by-name/vi/vimix-icon-theme/package.nix
+++ b/pkgs/by-name/vi/vimix-icon-theme/package.nix
@@ -53,6 +53,9 @@ lib.checkListOfEnum "${pname}: color variants"
     dontPatchELF = true;
     dontRewriteSymlinks = true;
 
+    # FIXME: https://github.com/vinceliuice/Vimix-icon-theme/issues/47
+    dontCheckForBrokenSymlinks = true;
+
     postPatch = ''
       patchShebangs install.sh
     '';
