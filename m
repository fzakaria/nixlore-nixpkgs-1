From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: disable native compilation on Darwin
Date: Wed, 23 Apr 2025 15:48:59 +0000
Message-ID: <401160.patch.9fc2bfda8314@nixpkgs.nixlore.dev>
In-Reply-To: <401160@nixpkgs.nixlore.dev>
References: <401160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401160/commits/9fc2bfda831466bbc62182f2095f5773eb51342d
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The duplicate `rpath` issue prevents running Emacs on macOS 15.4 and
also breaks the build on that platform, blocking the channels. From
asking around, it seems like native compilation shouldn’t have
such a huge impact on performance as to not make this worth it as
a temporary hack to unblock security fixes and give us more time to
sort out a proper solution.
---
 pkgs/applications/editors/emacs/make-emacs.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index b8156c5b3bcc..4f6fbd9a55c5 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -66,7 +66,11 @@
   zlib,
 
   # Boolean flags
-  withNativeCompilation ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
+
+  # FIXME: Native compilation breaks build and runtime on macOS 15.4;
+  # see <https://github.com/NixOS/nixpkgs/issues/395169>.
+  withNativeCompilation ?
+    stdenv.buildPlatform.canExecute stdenv.hostPlatform && !stdenv.hostPlatform.isDarwin,
   noGui ? false,
   srcRepo ? true,
   withAcl ? false,
