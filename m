From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] svt-av1-psy: provide update script
Date: Thu, 13 Mar 2025 18:32:31 +0000
Message-ID: <389589.patch.c242cfde266d@nixpkgs.nixlore.dev>
In-Reply-To: <389589@nixpkgs.nixlore.dev>
References: <389589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389589/commits/c242cfde266dcba97271060426819eee20bfbfc3
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream recommends to use the master branch:
<https://github.com/psy-ex/svt-av1-psy/blob/master/README.md#other-changes>
---
 pkgs/by-name/sv/svt-av1-psy/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sv/svt-av1-psy/package.nix b/pkgs/by-name/sv/svt-av1-psy/package.nix
index afca7e84edfe..c9238ed3d7eb 100644
--- a/pkgs/by-name/sv/svt-av1-psy/package.nix
+++ b/pkgs/by-name/sv/svt-av1-psy/package.nix
@@ -5,6 +5,7 @@
   cmake,
   nasm,
   libdovi,
+  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -35,6 +36,11 @@ stdenv.mkDerivation (finalAttrs: {
     libdovi
   ];
 
+  passthru.updateScript = unstableGitUpdater {
+    branch = "master";
+    tagPrefix = "v";
+  };
+
   meta = {
     homepage = "https://github.com/psy-ex/svt-av1-psy";
     description = "Scalable Video Technology AV1 Encoder and Decoder";
