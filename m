From: "Matteo Pacini" <matteo@codecraft.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] no-more-secrets: init at 1.0.1
Date: Tue, 16 Jul 2024 20:20:40 +0000
Message-ID: <327734.patch.97dee4d3f63d@nixpkgs.nixlore.dev>
In-Reply-To: <327734@nixpkgs.nixlore.dev>
References: <327734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327734/commits/97dee4d3f63d93d885235d8b456da8383d6a6f46
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/no-more-secrets/package.nix | 39 +++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/no/no-more-secrets/package.nix

diff --git a/pkgs/by-name/no/no-more-secrets/package.nix b/pkgs/by-name/no/no-more-secrets/package.nix
new file mode 100644
index 000000000000..ddf6915ac5ef
--- /dev/null
+++ b/pkgs/by-name/no/no-more-secrets/package.nix
@@ -0,0 +1,39 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  ncurses,
+  installShellFiles,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "no-more-secrets";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "bartobri";
+    repo = "no-more-secrets";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-QVCEpplsZCSQ+Fq1LBtCuPBvnzgLsmLcSrxR+e4nA5I=";
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  buildInputs = [ ncurses ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 bin/nms $out/bin/nms
+    installManPage nms.6
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/bartobri/no-more-secrets";
+    description = "Command line tool that recreates the famous data decryption effect seen in the 1992 movie Sneakers";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ matteopacini ];
+    platforms = lib.platforms.unix;
+    mainProgram = "nms";
+  };
+})
