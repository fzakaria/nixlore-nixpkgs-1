From: "Naora" <jorisgundermann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] ocamlPackages.argon2: init at 1.0.2
Date: Tue, 01 Jul 2025 19:44:22 +0000
Message-ID: <421599.patch.e77213e7dae8@nixpkgs.nixlore.dev>
In-Reply-To: <421599@nixpkgs.nixlore.dev>
References: <421599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421599/commits/e77213e7dae8dbbb0891a69449a8b0cbe322059f
X-GitHub-Login: EduardoPazz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/argon2/default.nix          | 40 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/argon2/default.nix

diff --git a/pkgs/development/ocaml-modules/argon2/default.nix b/pkgs/development/ocaml-modules/argon2/default.nix
new file mode 100644
index 000000000000..0690ce740d3b
--- /dev/null
+++ b/pkgs/development/ocaml-modules/argon2/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchurl,
+  ctypes,
+  ctypes-foreign,
+  dune-configurator,
+  result,
+  libargon2,
+  buildDunePackage,
+}:
+
+buildDunePackage rec {
+  pname = "argon2";
+  version = "1.0.2";
+
+  minimalOCamlVersion = "4.02.3";
+
+  src = fetchurl {
+    url = "https://github.com/Khady/ocaml-argon2/releases/download/${version}/argon2-${version}.tbz";
+    hash = "sha256-NDsOV4kPT2SnSfNHDBAK+VKZgHDIKxW+dNJ/C5bQ8gU=";
+  };
+
+  buildInputs = [
+    dune-configurator
+  ];
+
+  propagatedBuildInputs = [
+    ctypes
+    ctypes-foreign
+    libargon2
+    result
+  ];
+
+  meta = {
+    homepage = "https://github.com/Khady/ocaml-argon2";
+    description = "Ocaml bindings to Argon2";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ naora ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 60b0c32f3b75..5ccb767f9f93 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -46,6 +46,8 @@ let
 
         apron = callPackage ../development/ocaml-modules/apron { };
 
+        argon2 = callPackage ../development/ocaml-modules/argon2 { };
+
         arg-complete = callPackage ../development/ocaml-modules/arg-complete { };
 
         arp = callPackage ../development/ocaml-modules/arp { };
