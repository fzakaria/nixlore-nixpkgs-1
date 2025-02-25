From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-vackup: init at 0-unstable-2024-11-01
Date: Tue, 25 Feb 2025 13:49:21 +0000
Message-ID: <385023.patch.cebb4d9522a0@nixpkgs.nixlore.dev>
In-Reply-To: <385023@nixpkgs.nixlore.dev>
References: <385023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385023/commits/cebb4d9522a0abd36fc7e8138fd31ed9c59ccf39
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docker-vackup/package.nix | 45 +++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/do/docker-vackup/package.nix

diff --git a/pkgs/by-name/do/docker-vackup/package.nix b/pkgs/by-name/do/docker-vackup/package.nix
new file mode 100644
index 000000000000..c3f8cbde0c99
--- /dev/null
+++ b/pkgs/by-name/do/docker-vackup/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  bash,
+  docker,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "docker-vackup";
+  version = "0-unstable-2024-11-01";
+
+  src = fetchFromGitHub {
+    owner = "BretFisher";
+    repo = "docker-vackup";
+    rev = "2a8a73136302af0bebeb7f210fc14be868ab2958";
+    hash = "sha256-/iMQNnkRNTMiw+E6Wv/WatRB0DnapOVWqqszluUFed4=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  patchPhase = ''
+    substituteInPlace vackup --replace-fail "/bin/bash" "${lib.getExe bash}"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 vackup "$out/bin/vackup"
+
+    wrapProgram "$out/bin/vackup" \
+      --suffix PATH : ${lib.makeBinPath [ docker ]}
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Shell script to backup and restore Docker volumes";
+    homepage = "https://github.com/BretFisher/docker-vackup";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ liberodark ];
+    mainProgram = "vackup";
+  };
+})
