From: "evris99" <cptevris@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] timew-sync-client: init at 1.0.1-unstable-2024-08-05
Date: Sat, 13 Jul 2024 22:16:21 +0000
Message-ID: <326945.patch.fc3800db5100@nixpkgs.nixlore.dev>
In-Reply-To: <326945@nixpkgs.nixlore.dev>
References: <326945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326945/commits/fc3800db5100e29f90f24cb6c11f355c957dd791
X-GitHub-Login: evris99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/timew-sync-client/package.nix | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ti/timew-sync-client/package.nix

diff --git a/pkgs/by-name/ti/timew-sync-client/package.nix b/pkgs/by-name/ti/timew-sync-client/package.nix
new file mode 100644
index 000000000000..1635865e33f0
--- /dev/null
+++ b/pkgs/by-name/ti/timew-sync-client/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "timew-sync-client";
+  version = "1.0.1-unstable-2024-08-05";
+
+  src = fetchFromGitHub {
+    owner = "timewarrior-synchronize";
+    repo = "timew-sync-client";
+    rev = "de3442bd29b071f54cd1e10af99f3378a83b4794";
+    hash = "sha256-AKRAMEUTIPvR+kaEZZYjd4II2KzYZTwRgGzFMGD5aio=";
+  };
+
+  pyproject = true;
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    requests
+    jwcrypto
+    pyjwt
+    colorama
+  ];
+
+  meta = {
+    description = "Client component of timewarrior synchronization application";
+    mainProgram = "timew-sync-client";
+    homepage = "https://github.com/timewarrior-synchronize/timew-sync-client";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      evris99
+      errnoh
+    ];
+  };
+}
