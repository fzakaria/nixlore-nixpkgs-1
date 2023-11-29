From: "annalee" <150648636+a-n-n-a-l-e-e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liberasurecode: ignore strict prototypes on clang; fix darwin
Date: Wed, 29 Nov 2023 04:27:31 +0000
Message-ID: <270812.patch.015010b70823@nixpkgs.nixlore.dev>
In-Reply-To: <270812@nixpkgs.nixlore.dev>
References: <270812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270812/commits/015010b7082323b2fd7ce264e8d5544298f9dc19
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0d220827ac37547654418b9e1880e225521ee562)
---
 pkgs/applications/misc/liberasurecode/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/liberasurecode/default.nix b/pkgs/applications/misc/liberasurecode/default.nix
index 289423c61220..5910bc3eb532 100644
--- a/pkgs/applications/misc/liberasurecode/default.nix
+++ b/pkgs/applications/misc/liberasurecode/default.nix
@@ -29,7 +29,11 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ zlib ];
 
-  configureFlags = [ "--enable-doxygen" ];
+  configureFlags = [
+    "--enable-doxygen"
+  ] ++ lib.optionals stdenv.cc.isClang [
+    "CFLAGS=-Wno-error=strict-prototypes"
+  ];
 
   postInstall = ''
     # remove useless man pages about directories
