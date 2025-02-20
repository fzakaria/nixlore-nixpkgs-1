From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] legendary-heroic: init at 0.20.36
Date: Thu, 20 Feb 2025 05:33:03 +0000
Message-ID: <383560.patch.43bd67d4ce6d@nixpkgs.nixlore.dev>
In-Reply-To: <383560@nixpkgs.nixlore.dev>
References: <383560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383560/commits/43bd67d4ce6d0a546d631e5ab3833f5598c17ec3
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/legendary-heroic/package.nix | 42 ++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/le/legendary-heroic/package.nix

diff --git a/pkgs/by-name/le/legendary-heroic/package.nix b/pkgs/by-name/le/legendary-heroic/package.nix
new file mode 100644
index 000000000000..c0fbd88df158
--- /dev/null
+++ b/pkgs/by-name/le/legendary-heroic/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  gitUpdater,
+  fetchFromGitHub,
+  python3Packages,
+}:
+let
+  version = "0.20.36";
+in
+python3Packages.buildPythonApplication {
+  pname = "legendary-heroic";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "Heroic-Games-Launcher";
+    repo = "legendary";
+    rev = version;
+    sha256 = "sha256-+aywgd5RZfkmVuA0MaF2/Ie4a5If/zQxvVCcTfGpQpE=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    requests
+    filelock
+  ];
+
+  disabled = python3Packages.pythonOlder "3.8";
+
+  pythonImportsCheck = [ "legendary" ];
+
+  meta = with lib; {
+    description = "Free and open-source Epic Games Launcher alternative";
+    longDescription = ''
+      This is the Heroic Games Launcher's fork of legendary.
+    '';
+    homepage = "https://github.com/Heroic-Games-Launcher/legendary";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ aidalgol ];
+    mainProgram = "legendary";
+  };
+
+  passthru.updateScript = gitUpdater { };
+}
