From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] soularr: init at 0-unstable-2025-04-14
Date: Wed, 16 Apr 2025 01:11:36 +0000
Message-ID: <399031.patch.c57f37954928@nixpkgs.nixlore.dev>
In-Reply-To: <399031@nixpkgs.nixlore.dev>
References: <399031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399031/commits/c57f379549287d28b33c28943dd890a1c1d6caa5
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soularr/package.nix | 47 +++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/so/soularr/package.nix

diff --git a/pkgs/by-name/so/soularr/package.nix b/pkgs/by-name/so/soularr/package.nix
new file mode 100644
index 000000000000..edb4056e65c4
--- /dev/null
+++ b/pkgs/by-name/so/soularr/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchFromGitHub,
+  installShellFiles,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "soularr";
+  version = "0-unstable-2025-04-14";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "mrusse";
+    repo = "soularr";
+    rev = "df9945dcf224096a21edabfc7e98b638f3ce1191";
+    hash = "sha256-HVv6Nz59M6YtdiAb30Xwv1pmZPNs0ByfozMyf5/Xhq8=";
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  dependencies = with python3Packages; [
+    music-tag
+    pyarr
+    slskd-api
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mv soularr{.py,}
+    installBin soularr
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Python script that connects Lidarr with Soulseek";
+    homepage = "https://soularr.net/";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ getchoo ];
+    mainProgram = "soularr";
+  };
+}
