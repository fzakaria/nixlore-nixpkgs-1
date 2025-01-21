From: "tochiaha" <tochipreciousahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scap-security-guide: init at 0.1.75
Date: Tue, 21 Jan 2025 20:05:34 +0000
Message-ID: <375627.patch.d8541a4b771c@nixpkgs.nixlore.dev>
In-Reply-To: <375627@nixpkgs.nixlore.dev>
References: <375627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375627/commits/d8541a4b771c59a18d1712a548f6e196416ecec1
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sc/scap-security-guide/package.nix        | 84 +++++++++++++++++++
 1 file changed, 84 insertions(+)
 create mode 100755 pkgs/by-name/sc/scap-security-guide/package.nix

diff --git a/pkgs/by-name/sc/scap-security-guide/package.nix b/pkgs/by-name/sc/scap-security-guide/package.nix
new file mode 100755
index 000000000000..8636e9edba3c
--- /dev/null
+++ b/pkgs/by-name/sc/scap-security-guide/package.nix
@@ -0,0 +1,84 @@
+{
+  ansible-lint,
+  bats,
+  cmake-lint,
+  cmake,
+  fetchFromGitHub,
+  lib,
+  libxml2,
+  libxslt,
+  linkchecker,
+  openscap,
+  python3Packages,
+  stdenv,
+  shellcheck,
+  yamllint,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "scap-security-guide";
+  version = "0.1.75";
+
+  src = fetchFromGitHub {
+    owner = "ComplianceAsCode";
+    repo = "content";
+    tag = "v${version}";
+    hash = "sha256-fS0zvWIKyGAhqgBzFuELA/1iJa4N0whsnc9h/uwA3Ao=";
+  };
+
+  postPatch = ''
+    substituteInPlace build-scripts/generate_guides.py \
+      --replace-fail "XCCDF_GUIDE_XSL = None" "XCCDF_GUIDE_XSL = \"${openscap}/share/openscap/xsl/xccdf-guide.xsl\""
+  '';
+
+  nativeBuildInputs =
+    with python3Packages;
+    [
+      sphinx
+      sphinxcontrib-jinjadomain
+      sphinx-rtd-theme
+      sphinx-jinja
+    ]
+    ++ [
+      cmake-lint
+      cmake
+    ];
+
+  buildInputs =
+    with python3Packages;
+    [
+      ansible
+      jinja2
+      json2html
+      myst-parser
+      mypy
+      openpyxl
+      pcre2-py
+      pygithub
+      pyyaml
+      pandas
+      pycompliance
+      prometheus-async
+      ruamel-yaml
+      voluptuous-stubs
+      yamllint
+    ]
+    ++ [
+      ansible-lint
+      bats
+      libxslt
+      libxml2
+      linkchecker
+      openscap
+      shellcheck
+      yamllint
+    ];
+
+  meta = {
+    description = "Security automation content in SCAP, Bash, Ansible, and other formats";
+    homepage = "https://github.com/ComplianceAsCode/content";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ tochiaha ];
+    platforms = lib.platforms.all;
+  };
+}
