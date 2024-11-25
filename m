From: "Bonus" <root@bonusplay.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mktxp: init at 1.2.9
Date: Mon, 25 Nov 2024 22:16:57 +0000
Message-ID: <359136.patch.85771fe4de92@nixpkgs.nixlore.dev>
In-Reply-To: <359136@nixpkgs.nixlore.dev>
References: <359136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359136/commits/85771fe4de92f2f0900be97f4af75e1f1be306ef
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mk/mktxp/package.nix | 46 +++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/mk/mktxp/package.nix

diff --git a/pkgs/by-name/mk/mktxp/package.nix b/pkgs/by-name/mk/mktxp/package.nix
new file mode 100644
index 000000000000..3c65e316e4b7
--- /dev/null
+++ b/pkgs/by-name/mk/mktxp/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+let
+  version = "1.2.9";
+in
+python3Packages.buildPythonApplication {
+  pname = "mktxp";
+  inherit version;
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "akpw";
+    repo = "mktxp";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-LPCx5UJuL22aRbRYD+GkDAQ/0RCi+WJwvsF86ZQ01JY=";
+  };
+
+  nativeBuildInputs = with python3Packages; [
+    pypaInstallHook
+    setuptoolsBuildHook
+  ];
+
+  dependencies = with python3Packages; [
+    prometheus-client
+    routeros-api
+    configobj
+    humanize
+    texttable
+    speedtest-cli
+    waitress
+    packaging
+  ];
+
+  meta = {
+    homepage = "https://github.com/akpw/mktxp";
+    changelog = "https://github.com/akpw/mktxp/releases/tag/v${version}";
+    description = "Prometheus Exporter for Mikrotik RouterOS devices";
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.BonusPlay ];
+    mainProgram = "mktxp";
+  };
+}
