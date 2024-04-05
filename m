From: "Lucas Denefle" <lucas.denefle@converge.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kicost: init at 1.1.18
Date: Fri, 05 Apr 2024 09:33:13 +0000
Message-ID: <301782.patch.23795f450159@nixpkgs.nixlore.dev>
In-Reply-To: <301782@nixpkgs.nixlore.dev>
References: <301782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301782/commits/23795f4501599d00a771ba7cddeecb15f968a45f
X-GitHub-Login: ldenefle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kicost/package.nix | 38 ++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ki/kicost/package.nix

diff --git a/pkgs/by-name/ki/kicost/package.nix b/pkgs/by-name/ki/kicost/package.nix
new file mode 100644
index 000000000000..2235be49b872
--- /dev/null
+++ b/pkgs/by-name/ki/kicost/package.nix
@@ -0,0 +1,38 @@
+{ lib, fetchFromGitHub, python3 }:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "kicost";
+  version = "1.1.18";
+
+  src = fetchFromGitHub {
+    owner = "hildogjr";
+    repo = "KiCost";
+    rev = "v${version}";
+    hash = "sha256-mU8drY0D+zTGlrmvK/80in3QsXI8tgLSUKl3eFpaHS8=";
+    fetchSubmodules = true;
+  };
+
+  dependencies = with python3.pkgs; [
+    beautifulsoup4
+    lxml
+    xlsxwriter
+    tqdm
+    requests
+    validators
+    wxpython
+    colorama
+    pyyaml
+    kicost-digikey-api-v3
+  ];
+
+  doCheck = true;
+  pythonImportsCheck = [ "kicost" ];
+
+  meta = with lib; {
+    description = "Build cost spreadsheet for a KiCad project";
+    homepage = "https://hildogjr.github.io/KiCost";
+    license = licenses.mit;
+    maintainers = with maintainers; [ sephalon ldenefle ];
+    mainProgram = "kicost";
+  };
+}
