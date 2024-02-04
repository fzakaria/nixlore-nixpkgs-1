From: "lychee" <itslychee@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gwakeonlan: init at 0.8.5
Date: Sun, 04 Feb 2024 11:10:58 +0000
Message-ID: <286251.patch.bd0d763d4323@nixpkgs.nixlore.dev>
In-Reply-To: <286251@nixpkgs.nixlore.dev>
References: <286251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286251/commits/bd0d763d432348312a7f873628c32a3a4f856315
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gw/gwakeonlan/package.nix | 32 ++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/gw/gwakeonlan/package.nix

diff --git a/pkgs/by-name/gw/gwakeonlan/package.nix b/pkgs/by-name/gw/gwakeonlan/package.nix
new file mode 100644
index 000000000000..2be0d3239c00
--- /dev/null
+++ b/pkgs/by-name/gw/gwakeonlan/package.nix
@@ -0,0 +1,32 @@
+{
+  fetchFromGitHub,
+  python310Packages,
+  wrapGAppsHook,
+  gobject-introspection,
+  gettext
+}:
+python310Packages.buildPythonPackage rec {
+  pname = "gwakeonlan";
+  version = "0.8.5";
+  format = "setuptools";
+
+  nativeBuildInputs = [
+    wrapGAppsHook
+    gettext
+    gobject-introspection
+  ];
+  propagatedBuildInputs = with python310Packages; [
+    pyxdg
+    pygobject3
+  ];
+
+  doCheck = false;
+
+  src = fetchFromGitHub {
+    repo = "gwakeonlan";
+    owner = "muflone";
+    rev = "refs/tags/${version}";
+    hash = "sha256-e2X6nO0v9ZLV2RIc9S9j215if5TwK0kQpMz1RV8Rekw=";
+  };
+}
+
