From: "Stefano De Vuono" <io@stefanodevuono.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] change replace to replace-fail
Date: Fri, 28 Feb 2025 05:02:01 +0000
Message-ID: <385730.patch.e1b8acf7ca9c@nixpkgs.nixlore.dev>
In-Reply-To: <385730@nixpkgs.nixlore.dev>
References: <385730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385730/commits/e1b8acf7ca9c56164dfe6f22dbdc2f81c801c50f
X-GitHub-Login: StefanoDeVuono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jupyter-kernels/xeus-cling/xeus-cling.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/jupyter-kernels/xeus-cling/xeus-cling.nix b/pkgs/applications/editors/jupyter-kernels/xeus-cling/xeus-cling.nix
index 9202704a3555..af0c5cce88f3 100644
--- a/pkgs/applications/editors/jupyter-kernels/xeus-cling/xeus-cling.nix
+++ b/pkgs/applications/editors/jupyter-kernels/xeus-cling/xeus-cling.nix
@@ -88,11 +88,11 @@ clangStdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace src/xmagics/executable.cpp \
-      --replace "getDataLayout" "getDataLayoutString"
+      --replace-fail "getDataLayout" "getDataLayoutString"
     substituteInPlace src/xmagics/execution.cpp \
-      --replace "simplisticCastAs" "castAs"
+      --replace-fail "simplisticCastAs" "castAs"
     substituteInPlace src/xmime_internal.hpp \
-      --replace "code.str()" "code.str().str()"
+      --replace-fail "code.str()" "code.str().str()"
   '';
 
   dontStrip = debug;
