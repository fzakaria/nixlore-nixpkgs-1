From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vfkit: fix race condition in test suite
Date: Sun, 09 Mar 2025 21:51:39 +0000
Message-ID: <388542.patch.33a394800c3f@nixpkgs.nixlore.dev>
In-Reply-To: <388542@nixpkgs.nixlore.dev>
References: <388542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388542/commits/33a394800c3f90570b0724295460f7c26ebc4469
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #373493

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 pkgs/by-name/vf/vfkit/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/vf/vfkit/package.nix b/pkgs/by-name/vf/vfkit/package.nix
index c18063b512b6..ac101df46ded 100644
--- a/pkgs/by-name/vf/vfkit/package.nix
+++ b/pkgs/by-name/vf/vfkit/package.nix
@@ -4,6 +4,7 @@
   buildGoModule,
   darwin,
   fetchFromGitHub,
+  fetchpatch2,
   nix-update-script,
   testers,
   vfkit,
@@ -20,6 +21,13 @@ buildGoModule rec {
     hash = "sha256-uBFL3iZLpGcVUSgZSoq8FI87CDAr3NI8uu+u5UsrZCc=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/crc-org/vfkit/pull/276/commits/97ad151b208593d2fa0227ef5117f1ff2667b562.patch?full_index=1";
+      hash = "sha256-rcKLMXk5B2JoDpsNH4+aBmOidh9HtVQeYhx5q1raFJU=";
+    })
+  ];
+
   vendorHash = "sha256-+5QZcoI+/98hyd87NV6uX/VZqd5z38fk7K7RibX/9vw=";
 
   subPackages = [ "cmd/vfkit" ];
