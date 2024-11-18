From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_mpv:_restore_non=E2=80=90obsolete_Swift_library_pat?= =?utf-8?q?h_hack?=
Date: Mon, 18 Nov 2024 11:00:21 +0000
Message-ID: <356921.patch.0eefcac2f3e3@nixpkgs.nixlore.dev>
In-Reply-To: <356921@nixpkgs.nixlore.dev>
References: <356921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356921/commits/0eefcac2f3e3a46a1637dedb575865dd0a6c2697
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out that it’s not obsolete; it avoids a runtime dependency
on the Swift wrapper because of some weird stuff we do. This should
probably be fixed in the Swift packaging, but let’s fix the closure
size again for now and add a comment for that.

This reverts commit 84d64ade98bd69f4dbe3534560e15dae2839d1d4.

Fixes: #356861
(cherry picked from commit 8d9ac2131da3f6938512912b874d0ff22cb1a48a)
---
 pkgs/applications/video/mpv/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index 8624506e52e4..30a3fa8be994 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -129,6 +129,12 @@ stdenv.mkDerivation (finalAttrs: {
     ''
   ];
 
+  # Ensure we reference 'lib' (not 'out') of Swift.
+  # TODO: Remove this once the Swift wrapper doesn’t include these.
+  preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    export SWIFT_LIB_DYNAMIC="${lib.getLib swift.swift}/lib/swift/macosx"
+  '';
+
   mesonFlags = [
     (lib.mesonOption "default_library" "shared")
     (lib.mesonBool "libmpv" true)
