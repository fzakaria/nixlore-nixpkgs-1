From: "ob7" <dev@ob7.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sla2pdf: init at 0.0.1
Date: Sun, 15 Dec 2024 13:45:30 +0000
Message-ID: <365371.patch.a221d5e8d745@nixpkgs.nixlore.dev>
In-Reply-To: <365371@nixpkgs.nixlore.dev>
References: <365371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365371/commits/a221d5e8d7454104881e20c26f1d90467a95b06f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Converts Scribus .SLA files to PDF from command line
https://github.com/sla2pdf-team/sla2pdf
https://scribus.net

(cherry picked from commit 5a04e3634938684e81c3063166d9ed65f858bf50)
---
 pkgs/by-name/sl/sla2pdf/package.nix | 36 +++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/sl/sla2pdf/package.nix

diff --git a/pkgs/by-name/sl/sla2pdf/package.nix b/pkgs/by-name/sl/sla2pdf/package.nix
new file mode 100644
index 000000000000..92138f3c998e
--- /dev/null
+++ b/pkgs/by-name/sl/sla2pdf/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  scribus,
+}:
+
+python3.pkgs.buildPythonApplication {
+  pname = "sla2pdf";
+  version = "0.0.1-unstable-2023-05-17";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sla2pdf-team";
+    repo = "sla2pdf";
+    rev = "1524e6ca490da71eb201ff13bf32ef7206b0e4ef";
+    hash = "sha256-mvZ6Es8TLJmNwdacRJ3Gw5z0nI6xW1igz50yjIFBUds=";
+  };
+
+  build-system = [ python3.pkgs.setuptools ];
+
+  makeWrapperArgs = [
+    "--prefix PATH : ${lib.makeBinPath [ scribus ]}"
+  ];
+
+  meta = {
+    description = "Convert Scribus SLA files to PDF from the command line";
+    homepage = "https://github.com/sla2pdf-team/sla2pdf";
+    license = with lib.licenses; [
+      cc-by-40
+      mpl20
+    ];
+    maintainers = with lib.maintainers; [ ob7 ];
+    mainProgram = "sla2pdf";
+  };
+}
