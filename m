From: "Asier Armenteros" <me@exploitoverload.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adcskiller: init at 0-unstable-2024-05-19
Date: Thu, 26 Sep 2024 20:55:19 +0000
Message-ID: <344732.patch.226b0bf800d9@nixpkgs.nixlore.dev>
In-Reply-To: <344732@nixpkgs.nixlore.dev>
References: <344732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344732/commits/226b0bf800d99f9664cf8a1d9fa317b626381497
X-GitHub-Login: exploitoverload
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adcskiller/package.nix | 46 ++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ad/adcskiller/package.nix

diff --git a/pkgs/by-name/ad/adcskiller/package.nix b/pkgs/by-name/ad/adcskiller/package.nix
new file mode 100644
index 000000000000..210795136602
--- /dev/null
+++ b/pkgs/by-name/ad/adcskiller/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+  coercer,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "adcskiller";
+  version = "0-unstable-2024-05-19";
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "grimlockx";
+    repo = "ADCSKiller";
+    rev = "d74bfea91f24a09df74262998d60f213609b45c6";
+    hash = "sha256-ekyGDM9up3h6h21uLEstgn33x+KngX4tOLMhL4B6BA8=";
+  };
+
+  buildInputs = [
+    coercer
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    ldap3
+    certipy
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -vD $pname.py $out/bin/$pname
+
+    substituteInPlace $out/bin/$pname --replace '"Coercer"' '"coercer"'
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Python-based tool designed to automate the process of discovering and exploiting Active Directory Certificate Services (ADCS) vulnerabilities";
+    homepage = "https://github.com/grimlockx/ADCSKiller";
+    license = licenses.mit;
+    maintainers = with maintainers; [ exploitoverload ];
+    mainProgram = "ADCSKiller";
+  };
+}
