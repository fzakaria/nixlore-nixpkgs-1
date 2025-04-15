From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kexec-tools: Enable update script
Date: Tue, 15 Apr 2025 02:09:00 +0000
Message-ID: <398740.patch.c27566a86117@nixpkgs.nixlore.dev>
In-Reply-To: <398740@nixpkgs.nixlore.dev>
References: <398740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398740/commits/c27566a861179db10bc7790990fa8bcc184742da
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Easier regexes cause false-positives with several tags. So this is the
simplest one I've found.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/ke/kexec-tools/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ke/kexec-tools/package.nix b/pkgs/by-name/ke/kexec-tools/package.nix
index 5eef5475390e..eaaa22ab1a92 100644
--- a/pkgs/by-name/ke/kexec-tools/package.nix
+++ b/pkgs/by-name/ke/kexec-tools/package.nix
@@ -4,6 +4,7 @@
   buildPackages,
   fetchurl,
   fetchpatch,
+  gitUpdater,
   zlib,
 }:
 
@@ -46,6 +47,12 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  passthru.updateScript = gitUpdater {
+    url = "https://git.kernel.org/pub/scm/utils/kernel/kexec/kexec-tools.git";
+    rev-prefix = "v";
+    allowedVersions = "^([0-9]+\\.){2}[0-9]+$";
+  };
+
   meta = with lib; {
     homepage = "http://horms.net/projects/kexec/kexec-tools";
     description = "Tools related to the kexec Linux feature";
