From: =?utf-8?q?Marijan_Petri=C4=8Devi=C4=87?= <marijan.petricevic94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.tar-eio: init at 3.3.0
Date: Fri, 23 May 2025 15:41:12 +0000
Message-ID: <410204.patch.f544cd3181a1@nixpkgs.nixlore.dev>
In-Reply-To: <410204@nixpkgs.nixlore.dev>
References: <410204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410204/commits/f544cd3181a1bdbb408aceb8a2dab040d9079850
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/tar/eio.nix | 26 ++++++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix          |  4 ++++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/tar/eio.nix

diff --git a/pkgs/development/ocaml-modules/tar/eio.nix b/pkgs/development/ocaml-modules/tar/eio.nix
new file mode 100644
index 000000000000..dbdf250447a0
--- /dev/null
+++ b/pkgs/development/ocaml-modules/tar/eio.nix
@@ -0,0 +1,26 @@
+{
+  buildDunePackage,
+  tar,
+  eio,
+  git,
+}:
+
+buildDunePackage {
+  pname = "tar-eio";
+  inherit (tar) version src doCheck;
+
+  minimalOCamlVersion = "5.1";
+
+  propagatedBuildInputs = [
+    tar
+    eio
+  ];
+
+  nativeCheckInputs = [
+    git
+  ];
+
+  meta = tar.meta // {
+    description = "Decode and encode tar format files using Eio";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index b0f9d2f4e324..8c2a3770961d 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1968,6 +1968,10 @@ let
           inherit (pkgs) git;
         };
 
+        tar-eio = callPackage ../development/ocaml-modules/tar/eio.nix {
+          inherit (pkgs) git;
+        };
+
         tcpip = callPackage ../development/ocaml-modules/tcpip { };
 
         tcslib = callPackage ../development/ocaml-modules/tcslib { };
