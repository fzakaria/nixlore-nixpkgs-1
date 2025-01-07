From: "Samuel Rounce" <me@samuelrounce.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad: Add `withJava` option
Date: Tue, 07 Jan 2025 18:53:21 +0000
Message-ID: <371883.patch.95ef00ea69bc@nixpkgs.nixlore.dev>
In-Reply-To: <371883@nixpkgs.nixlore.dev>
References: <371883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371883/commits/95ef00ea69bcfd32f2a7af486fe277990f0236a3
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Allows plugins (such as Freerouting) run Java applications as part of
  their functionality.
---
 pkgs/applications/science/electronics/kicad/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
index 534bbbacae86..284c39c69cb4 100644
--- a/pkgs/applications/science/electronics/kicad/default.nix
+++ b/pkgs/applications/science/electronics/kicad/default.nix
@@ -28,6 +28,8 @@
   libngspice,
   withScripting ? true,
   python3,
+  withJava ? false,
+  jre,
   addons ? [ ],
   debug ? false,
   sanitizeAddress ? false,
@@ -204,6 +206,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ makeWrapper ] ++ optionals withScripting [ python.pkgs.wrapPython ];
 
+  buildInputs = optionals withJava [ jre ];
+
   # KICAD7_TEMPLATE_DIR only works with a single path (it does not handle : separated paths)
   # but it's used to find both the templates and the symbol/footprint library tables
   # https://gitlab.com/kicad/code/kicad/-/issues/14792
@@ -285,6 +289,7 @@ stdenv.mkDerivation rec {
         tool:
         "makeWrapper ${base}/${bin}/${tool} $out/bin/${tool} $makeWrapperArgs"
         + optionalString withScripting " --set PYTHONPATH \"$program_PYTHONPATH\""
+        + optionalString withJava " --set JAVA_HOME \"${jre}\""
       ) tools)
 
       # link in the CLI utils
