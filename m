From: =?utf-8?q?Marijan_Petri=C4=8Devi=C4=87?= <marijan.petricevic94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.oidc: init at 0.2.0
Date: Fri, 02 May 2025 21:43:20 +0000
Message-ID: <403751.patch.9cbc53b01945@nixpkgs.nixlore.dev>
In-Reply-To: <403751@nixpkgs.nixlore.dev>
References: <403751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403751/commits/9cbc53b019459f3c61ec8c88a90cc6937a5ce6f2
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/oidc/default.nix            | 39 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/oidc/default.nix

diff --git a/pkgs/development/ocaml-modules/oidc/default.nix b/pkgs/development/ocaml-modules/oidc/default.nix
new file mode 100644
index 000000000000..90984824ff40
--- /dev/null
+++ b/pkgs/development/ocaml-modules/oidc/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildDunePackage,
+  fetchurl,
+  jose,
+  uri,
+  junit_alcotest,
+}:
+
+buildDunePackage rec {
+  pname = "oidc";
+  version = "0.2.0";
+
+  src = fetchurl {
+    url = "https://github.com/ulrikstrid/ocaml-oidc/releases/download/v${version}/${pname}-v${version}.tbz";
+    hash = "sha256-NE/OW5BesVWhYfTmh3jP+A0TGML7m/Nw+tnafjMCIFo=";
+  };
+
+  propagatedBuildInputs = [
+    jose
+    uri
+  ];
+
+  doCheck = true;
+  checkInputs = [
+    junit_alcotest
+  ];
+
+  meta = {
+    description = "OpenID Connect implementation in OCaml.";
+    homepage = "https://github.com/ulrikstrid/ocaml-oidc";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      ulrikstrid
+      toastal
+      marijanp
+    ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 268c8b399e34..14175767c1db 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1616,6 +1616,8 @@ let
 
         ohex = callPackage ../development/ocaml-modules/ohex { };
 
+        oidc = callPackage ../development/ocaml-modules/oidc { };
+
         ojs = callPackage ../development/ocaml-modules/gen_js_api/ojs.nix { };
 
         omd = callPackage ../development/ocaml-modules/omd { };
