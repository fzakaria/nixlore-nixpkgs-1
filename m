From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kmax: init at 4.5.2
Date: Wed, 31 Jan 2024 19:18:15 +0000
Message-ID: <285338.patch.d64ec03f43fb@nixpkgs.nixlore.dev>
In-Reply-To: <285338@nixpkgs.nixlore.dev>
References: <285338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285338/commits/d64ec03f43fb30c3619487927029850167ac5eef
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/km/kmax/package.nix | 45 ++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/km/kmax/package.nix

diff --git a/pkgs/by-name/km/kmax/package.nix b/pkgs/by-name/km/kmax/package.nix
new file mode 100644
index 000000000000..7967dcaf7514
--- /dev/null
+++ b/pkgs/by-name/km/kmax/package.nix
@@ -0,0 +1,45 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, python3Packages
+}:
+
+let
+  finalAttrs = {
+    pname = "kmax";
+    version = "4.5.2";
+
+    src = fetchFromGitHub {
+      owner = "paulgazz";
+      repo = "kmax";
+      rev = "v${finalAttrs.version}";
+      hash = "sha256-9LAR+1MdT2YjsPAvmSIdiBTqUh5WYdJuREzLYHRMIMw=";
+    };
+
+    nativeBuildInputs = with python3Packages; [
+      setuptools
+    ];
+
+    propagatedBuildInputs = with python3Packages; [
+      packaging
+      regex
+      requests
+      whatthepatch
+      z3-solver
+    ];
+
+    nativeCheckInputs = with python3Packages; [
+      pytestCheckHook
+    ];
+
+    meta = {
+      homepage = "https://github.com/paulgazz/kmax";
+      description = "Linux Kconfig constraint SAT/SMT solver";
+      changelog = "https://github.com/paulgazz/kmax/releases/tag/${finalAttrs.src.rev}";
+      license = with lib.licenses; [ gpl2Plus ];
+      mainProgram = "kmax";
+      maintainers = with lib.maintainers; [ AndersonTorres ];
+    };
+  };
+in
+python3Packages.buildPythonPackage finalAttrs
