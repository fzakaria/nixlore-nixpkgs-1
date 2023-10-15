From: =?utf-8?q?Christina_S=C3=B8rensen?= <christina@cafkafk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] janet: fix tests on darwin
Date: Sun, 15 Oct 2023 03:05:12 +0000
Message-ID: <261147.patch.13b87f91e1ec@nixpkgs.nixlore.dev>
In-Reply-To: <261147@nixpkgs.nixlore.dev>
References: <261147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261147/commits/13b87f91e1ecf25e2a2679a316829ac6b39b164a
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Artturi <Artturin@artturin.com>
Signed-off-by: Christina Sørensen <christina@cafkafk.com>
---
 pkgs/development/interpreters/janet/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/interpreters/janet/default.nix b/pkgs/development/interpreters/janet/default.nix
index 9767b6a2639f..75d603050222 100644
--- a/pkgs/development/interpreters/janet/default.nix
+++ b/pkgs/development/interpreters/janet/default.nix
@@ -21,6 +21,10 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace janet.1 \
       --replace /usr/local/ $out/
+  '' + lib.optionalString stdenv.isDarwin ''
+    # error: Socket is not connected
+    substituteInPlace meson.build \
+      --replace "'test/suite-ev.janet'," ""
   '';
 
   nativeBuildInputs = [ meson ninja ];
