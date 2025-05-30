From: "MikeHorn-git" <MikeHornProton@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] recuperabit: init at 1.1.6-unstable-2025-03-02
Date: Fri, 30 May 2025 15:05:24 +0000
Message-ID: <412370.patch.009821d6b2d0@nixpkgs.nixlore.dev>
In-Reply-To: <412370@nixpkgs.nixlore.dev>
References: <412370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412370/commits/009821d6b2d043a4373482c4674a0d20c41f5e7b
X-GitHub-Login: MikeHorn-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/recuperabit/package.nix | 39 +++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/re/recuperabit/package.nix

diff --git a/pkgs/by-name/re/recuperabit/package.nix b/pkgs/by-name/re/recuperabit/package.nix
new file mode 100644
index 000000000000..d9818e8ff1ad
--- /dev/null
+++ b/pkgs/by-name/re/recuperabit/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication {
+  pname = "recuperabit";
+  version = "1.1.6-unstable-2025-03-02";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "Lazza";
+    repo = "RecuperaBit";
+    rev = "f762099345ba8a6c7388253ee8c0c6b2284d30b9";
+    hash = "sha256-1johhRBvFA3PszoEAulwnhV1ApsedzIC0aJSgUrgUX4=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    mkdir -p $out/share
+    cp -r . $out/share/recuperabit
+    chmod +x $out/share/recuperabit/main.py
+    ln -s $out/share/recuperabit/main.py $out/bin/recuperabit
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Tool for forensic file system reconstruction";
+    homepage = "https://github.com/Lazza/RecuperaBit";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ mikehorn ];
+    mainProgram = "recuperabit";
+  };
+}
