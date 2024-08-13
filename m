From: "Spencer Heywood" <github@heywoodlh.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ts-warp: init 1.5.4
Date: Tue, 13 Aug 2024 20:23:14 +0000
Message-ID: <334469.patch.96c1637f91e1@nixpkgs.nixlore.dev>
In-Reply-To: <334469@nixpkgs.nixlore.dev>
References: <334469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334469/commits/96c1637f91e147c9f5b7e953c09d3a7898b38e7c
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/ts-warp/package.nix | 32 +++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ts/ts-warp/package.nix

diff --git a/pkgs/by-name/ts/ts-warp/package.nix b/pkgs/by-name/ts/ts-warp/package.nix
new file mode 100644
index 000000000000..4a6f7c5707d4
--- /dev/null
+++ b/pkgs/by-name/ts/ts-warp/package.nix
@@ -0,0 +1,32 @@
+{
+  fetchFromGitHub,
+  lib,
+  stdenv,
+  which,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ts-warp";
+  version = "1.5.4";
+
+  src = fetchFromGitHub {
+    owner = "mezantrop";
+    repo = "ts-warp";
+    rev = finalAttrs.version;
+    hash = "sha256-iozjUHdiiP9Wg86W/LGUucd3sLC8gHMcYAbyAHT7WrQ=";
+  };
+
+  nativeBuildInputs = [ which ];
+
+  env.PREFIX = "$(out)";
+
+  meta = {
+    description = "Transparent proxy server and traffic wrapper";
+    homepage = "https://github.com/mezantrop/ts-warp";
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.unix;
+    changelog = "https://github.com/mezantrop/ts-warp/blob/${finalAttrs.version}/CHANGELOG.md";
+    maintainers = with lib.maintainers; [ heywoodlh ];
+    mainProgram = "ts-warp";
+  };
+})
