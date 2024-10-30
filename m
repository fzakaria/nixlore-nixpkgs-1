From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.srt: 0.3.0 -> 0.3.1
Date: Wed, 30 Oct 2024 02:56:40 +0000
Message-ID: <352262.patch.0dfc95becab4@nixpkgs.nixlore.dev>
In-Reply-To: <352262@nixpkgs.nixlore.dev>
References: <352262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352262/commits/0dfc95becab47446f3c2ae7c952ba3f30c641d44
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/srt/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/srt/default.nix b/pkgs/development/ocaml-modules/srt/default.nix
index d1e5ecd9ad55..e0184643e14f 100644
--- a/pkgs/development/ocaml-modules/srt/default.nix
+++ b/pkgs/development/ocaml-modules/srt/default.nix
@@ -7,24 +7,24 @@
 
 buildDunePackage rec {
   pname = "srt";
-  version = "0.3.0";
+  version = "0.3.1";
 
-  minimalOCamlVersion = "4.08";
+  minimalOCamlVersion = "4.12";
 
   src = fetchFromGitHub {
     owner = "savonet";
     repo = "ocaml-srt";
     rev = "v${version}";
-    sha256 = "sha256-iD18bCbouBuMpuSzruDZJoYz2YyN080RK8BavUF3beY=";
+    hash = "sha256-5KBiHNnZ+ukaXLC90ku9PqGUUK6csDY9VqVKeeX6BQ8=";
   };
 
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [ ctypes-foreign posix-socket srt ];
 
-  meta = with lib; {
+  meta = {
     description = "OCaml bindings for the libsrt library";
-    license = lib.licenses.gpl2Only;
+    license = lib.licenses.gpl2Plus;
     inherit (src.meta) homepage;
-    maintainers = with maintainers; [ vbgl dandellion ];
+    maintainers = with lib.maintainers; [ vbgl dandellion ];
   };
 }
