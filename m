From: "Anna Aurora" <anna@annaaurora.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatpak-pip-generator: init at unstable-2023-11-27
Date: Sat, 16 Dec 2023 15:54:03 +0000
Message-ID: <274751.patch.4ab2df8e17df@nixpkgs.nixlore.dev>
In-Reply-To: <274751@nixpkgs.nixlore.dev>
References: <274751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274751/commits/4ab2df8e17dfbb30e40db09949227938a4c8d73d
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Donovan Glover <donovan@dglover.co>
---
 .../fl/flatpak-pip-generator/package.nix      | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/fl/flatpak-pip-generator/package.nix

diff --git a/pkgs/by-name/fl/flatpak-pip-generator/package.nix b/pkgs/by-name/fl/flatpak-pip-generator/package.nix
new file mode 100644
index 000000000000..848b7a8f84e1
--- /dev/null
+++ b/pkgs/by-name/fl/flatpak-pip-generator/package.nix
@@ -0,0 +1,41 @@
+{ lib
+, python3Packages
+, fetchFromGitHub
+, makeWrapper
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "flatpak-pip-generator";
+  version = "unstable-2023-11-27";
+  pyproject = false;
+
+  flatpak-builder-tools = fetchFromGitHub {
+    owner = "flatpak";
+    repo = "flatpak-builder-tools";
+    rev = "f0614ca5871ed0588961235fb942bb64f6e29575";
+    hash = "sha256-AAebCrt8pGA9EidNupsMBFgKcS8qAdFS2Uvvp0IE6rM=";
+  };
+  src = "${flatpak-builder-tools}/pip";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  propagatedBuildInputs = with python3Packages; [
+    requirements-parser
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp flatpak-pip-generator $out/bin/
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Automatically generates flatpak-builder manifest from a pip package name";
+    licenses = with licenses; [ mit ];
+    homepage = "https://github.com/flatpak/flatpak-builder-tools/tree/master/pip";
+    maintainers = with maintainers; [ annaaurora ];
+  };
+}
