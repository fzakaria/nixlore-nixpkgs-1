From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] libprotoident: init at 2.0.15-2
Date: Fri, 06 Jun 2025 16:47:37 +0000
Message-ID: <414553.patch.bc2d7512026c@nixpkgs.nixlore.dev>
In-Reply-To: <414553@nixpkgs.nixlore.dev>
References: <414553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414553/commits/bc2d7512026c9de980fdb58720f961276bf23d66
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libprotoident/package.nix | 48 +++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/li/libprotoident/package.nix

diff --git a/pkgs/by-name/li/libprotoident/package.nix b/pkgs/by-name/li/libprotoident/package.nix
new file mode 100644
index 000000000000..6ae065b9b169
--- /dev/null
+++ b/pkgs/by-name/li/libprotoident/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  bison,
+  flex,
+  libtrace,
+  libflowmanager,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libprotoident";
+  version = "2.0.15-2";
+
+  src = fetchFromGitHub {
+    owner = "LibtraceTeam";
+    repo = "libprotoident";
+    tag = finalAttrs.version;
+    hash = "sha256-XiZ/UqF11eeeGudNXJqtTfPn5xWvHPKPrgqV7iHii0M=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    bison
+    flex
+  ];
+  buildInputs = [
+    libtrace
+    libflowmanager
+  ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=^([0-9.-]+)$" ]; };
+
+  meta = {
+    description = "Network traffic classification library that requires minimal application payload";
+    homepage = "https://github.com/LibtraceTeam/libprotoident";
+    changelog = "https://github.com/LibtraceTeam/libprotoident/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ felbinger ];
+    platforms = lib.platforms.unix;
+  };
+})
