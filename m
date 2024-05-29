From: "Reno Dakota" <170618376+paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfpx: use patch to fix clang build
Date: Wed, 29 May 2024 22:56:34 +0000
Message-ID: <315739.patch.ade424e602e6@nixpkgs.nixlore.dev>
In-Reply-To: <315739@nixpkgs.nixlore.dev>
References: <315739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315739/commits/ade424e602e67aad64574d47d14274f5f5c0381f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

register storage specifier which is not supported by c++17 and later
https://github.com/ImageMagick/libfpx/commit/5f340b0a490450b40302cc9948c7dfac60d40041

(cherry picked from commit 395122ffc10ccc91bf87eaf6fde3c2981da78915)
---
 pkgs/development/libraries/libfpx/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/libfpx/default.nix b/pkgs/development/libraries/libfpx/default.nix
index 5c77e0139e8a..a51b071dc934 100644
--- a/pkgs/development/libraries/libfpx/default.nix
+++ b/pkgs/development/libraries/libfpx/default.nix
@@ -24,6 +24,13 @@ stdenv.mkDerivation rec {
       url = "https://github.com/ImageMagick/libfpx/commit/c32b340581ba6c88c5092f374f655c7579b598a6.patch";
       sha256 = "1gbc0qb2ri1mj9r66wx0yn28fsr7zhhlyz2mwbica8wh34xijgz9";
     })
+    # fix clang build: remove register keyword
+    # remove on next update
+    (fetchpatch {
+      name = "remove-register-keyword.patch";
+      url = "https://github.com/ImageMagick/libfpx/commit/5f340b0a490450b40302cc9948c7dfac60d40041.patch";
+      hash = "sha256-6m9MFb1eWGK5cMvPmTu7uh3Pac65r2HPB8wJ8xc1O5o=";
+    })
   ];
 
   meta = with lib; {
