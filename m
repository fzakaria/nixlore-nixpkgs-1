From: "Jan Christoph Ebersbach" <jan-christoph.ebersbach@identinet.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] screenconfig: init at 0.1.0
Date: Mon, 12 Aug 2024 10:35:06 +0000
Message-ID: <334104.patch.ed9d23079539@nixpkgs.nixlore.dev>
In-Reply-To: <334104@nixpkgs.nixlore.dev>
References: <334104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334104/commits/ed9d23079539413d667b1e006a9479e061805b05
X-GitHub-Login: jceb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Leah Amelia Chen <github@acc.pluie.me>
---
 pkgs/by-name/sc/screenconfig/package.nix | 40 ++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/sc/screenconfig/package.nix

diff --git a/pkgs/by-name/sc/screenconfig/package.nix b/pkgs/by-name/sc/screenconfig/package.nix
new file mode 100644
index 000000000000..5c3942f08057
--- /dev/null
+++ b/pkgs/by-name/sc/screenconfig/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  xrandr,
+  srandrd,
+  feh,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "screenconfig";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jceb";
+    repo = "screenconfig";
+    tag = "v${version}";
+    hash = "sha256-X1Mz8UbOOW/4LM9IZoG/kbwv2G0EppTsacKapQMChkc=";
+  };
+  build-system = [ python3.pkgs.setuptools ];
+  dependencies = with python3.pkgs; [
+    toml
+  ];
+
+  propagatedBuildInputs = [
+    xrandr
+    srandrd
+    feh
+  ];
+
+  meta = {
+    description = "Automatic configuration of connected screens/monitors";
+    homepage = "https://github.com/jceb/screenconfig";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jceb ];
+    mainProgram = "screenconfig";
+  };
+}
