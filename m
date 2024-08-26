From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] eiquadprog: init at v1.2.9
Date: Mon, 26 Aug 2024 23:27:27 +0000
Message-ID: <337587.patch.9496aef133a5@nixpkgs.nixlore.dev>
In-Reply-To: <337587@nixpkgs.nixlore.dev>
References: <337587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337587/commits/9496aef133a55ecb9a6d9464e16e43234291926a
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eiquadprog/package.nix | 38 ++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ei/eiquadprog/package.nix

diff --git a/pkgs/by-name/ei/eiquadprog/package.nix b/pkgs/by-name/ei/eiquadprog/package.nix
new file mode 100644
index 000000000000..9380e7f9d2bf
--- /dev/null
+++ b/pkgs/by-name/ei/eiquadprog/package.nix
@@ -0,0 +1,38 @@
+{
+  boost,
+  cmake,
+  eigen,
+  fetchFromGitHub,
+  jrl-cmakemodules,
+  lib,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "eiquadprog";
+  version = "1.2.9";
+
+  src = fetchFromGitHub {
+    owner = "stack-of-tasks";
+    repo = "eiquadprog";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-VqRx06sCCZrnB+NWm6Z9OMKzjKQIydGgKQU6fMY7phk=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    jrl-cmakemodules
+  ];
+  propagatedBuildInputs = [ eigen ];
+  checkInputs = [ boost ];
+
+  doCheck = true;
+
+  meta = {
+    description = "C++ reimplementation of eiquadprog";
+    homepage = "https://github.com/stack-of-tasks/eiquadprog";
+    changelog = "https://github.com/stack-of-tasks/eiquadprog/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ nim65s ];
+  };
+})
