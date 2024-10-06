From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dinit: init at 0.19.0
Date: Sun, 06 Oct 2024 14:29:27 +0000
Message-ID: <346889.patch.63cced391718@nixpkgs.nixlore.dev>
In-Reply-To: <346889@nixpkgs.nixlore.dev>
References: <346889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346889/commits/63cced3917186fe11d4d773c2e533f1ea90de385
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dinit/package.nix | 51 +++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/di/dinit/package.nix

diff --git a/pkgs/by-name/di/dinit/package.nix b/pkgs/by-name/di/dinit/package.nix
new file mode 100644
index 000000000000..26f1ad4c7e60
--- /dev/null
+++ b/pkgs/by-name/di/dinit/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  m4,
+  installShellFiles,
+  util-linux,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "dinit";
+  version = "0.19.0";
+
+  src = fetchFromGitHub {
+    owner = "davmac314";
+    repo = "dinit";
+    rev = "v${version}";
+    hash = "sha256-ApB0pEFSyawNASF/rqRmhT4FLofZzYmNdNmG2FGpnnk=";
+  };
+
+  postPatch = ''
+    substituteInPlace src/shutdown.cc \
+      --replace-fail '"/bin/umount"' '"${util-linux}/bin/umount"' \
+      --replace-fail '"/sbin/swapoff"' '"${util-linux}/bin/swapoff"'
+  '';
+
+  nativeBuildInputs = [
+    m4
+    installShellFiles
+  ];
+
+  configureFlags = [
+    "--prefix=${placeholder "out"}"
+    "--sbindir=${placeholder "out"}/bin"
+  ];
+
+  postInstall = ''
+    installShellCompletion --cmd dinitctl \
+      --bash contrib/shell-completion/bash/dinitctl \
+      --fish contrib/shell-completion/fish/dinitctl.fish \
+      --zsh contrib/shell-completion/zsh/_dinit
+  '';
+
+  meta = {
+    description = "A service manager / supervision system, which can (on Linux) also function as a system manager and init";
+    homepage = "https://davmac.org/projects/dinit";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ aanderse ];
+    platforms = lib.platforms.unix;
+  };
+}
