From: "Dustin Frisch" <fooker@lab.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] softflowd: init at 1.1.1
Date: Thu, 06 Feb 2025 11:52:58 +0000
Message-ID: <379809.patch.5d6a9de30a5a@nixpkgs.nixlore.dev>
In-Reply-To: <379809@nixpkgs.nixlore.dev>
References: <379809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379809/commits/5d6a9de30a5a5e5b863b283d17bae11e4393d35b
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/softflowd/package.nix | 46 +++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/so/softflowd/package.nix

diff --git a/pkgs/by-name/so/softflowd/package.nix b/pkgs/by-name/so/softflowd/package.nix
new file mode 100644
index 000000000000..658717151141
--- /dev/null
+++ b/pkgs/by-name/so/softflowd/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  libpcap,
+  versionCheckHook,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "softflowd";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "irino";
+    repo = "softflowd";
+    tag = "softflowd-v${finalAttrs.version}";
+    hash = "sha256-qWHwkXT1Lw8fe9nELaMB6EzAnNxsDvxiLWH3AacVZeA=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
+  buildInputs = [
+    libpcap
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = gitUpdater { rev-prefix = "softflowd-v"; };
+
+  meta = {
+    description = "Flow-based network traffic analyser capable of Cisco NetFlow";
+    homepage = "https://github.com/irino/softflowd";
+    changelog = "https://github.com/irino/softflowd/releases/tag/spftflowd-v${finalAttrs.version}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ fooker ];
+    platforms = lib.platforms.unix;
+  };
+})
