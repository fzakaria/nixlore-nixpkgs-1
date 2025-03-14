From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-redis: init at 2.2.0
Date: Fri, 14 Mar 2025 13:13:35 +0000
Message-ID: <389811.patch.1bf0add4540a@nixpkgs.nixlore.dev>
In-Reply-To: <389811@nixpkgs.nixlore.dev>
References: <389811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389811/commits/1bf0add4540a3062d9e53672de0ed6e6f25417b7
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/gu/guile-redis/package.nix | 42 +++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/gu/guile-redis/package.nix

diff --git a/pkgs/by-name/gu/guile-redis/package.nix b/pkgs/by-name/gu/guile-redis/package.nix
new file mode 100644
index 000000000000..d99a78d797dc
--- /dev/null
+++ b/pkgs/by-name/gu/guile-redis/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  guile,
+  pkg-config,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "guile-redis";
+  version = "2.2.0";
+
+  src = fetchFromGitHub {
+    owner = "aconchillo";
+    repo = "guile-redis";
+    tag = finalAttrs.version;
+    hash = "sha256-0lObXRBn4yZi2S+MeesT1Z/vJWb907BHknA4hOQOYzE=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    guile
+    pkg-config
+  ];
+
+  buildInputs = [ guile ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Redis module for Guile";
+    homepage = "https://github.com/aconchillo/guile-redis";
+    changelog = "https://github.com/aconchillo/guile-redis/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    platforms = guile.meta.platforms;
+  };
+})
