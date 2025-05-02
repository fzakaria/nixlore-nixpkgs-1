From: "Benedikt Rips" <benedikt.rips@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rl_custom_function: init at 0-unstable-2023-03-02
Date: Fri, 02 May 2025 08:26:19 +0000
Message-ID: <403580.patch.fe0a474d93fd@nixpkgs.nixlore.dev>
In-Reply-To: <403580@nixpkgs.nixlore.dev>
References: <403580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403580/commits/fe0a474d93fd589c71cde8ca158270e3452177bb
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/rl/rl_custom_function/package.nix | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/rl/rl_custom_function/package.nix

diff --git a/pkgs/by-name/rl/rl_custom_function/package.nix b/pkgs/by-name/rl/rl_custom_function/package.nix
new file mode 100644
index 000000000000..f68062cc5942
--- /dev/null
+++ b/pkgs/by-name/rl/rl_custom_function/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "rl_custom_function";
+  version = "0-unstable-2023-03-02";
+
+  src = fetchFromGitHub {
+    owner = "lincheney";
+    repo = "rl_custom_function";
+    rev = "398f757aa3a098a7e2a1e0bf8a8746c16bdf2f2d";
+    hash = "sha256-A8k3ciFyYqHwVo2AjfGfxpqvL+ej39Yqfw2Fizby5BM=";
+  };
+
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-TFOlsWX9PJkOnsqU7JcLhzXX5tNgJUp5z8GKOT/kulU=";
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Inject custom functions into readline";
+    homepage = "https://github.com/lincheney/rl_custom_function";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.bmrips ];
+    platforms = lib.platforms.all;
+    badPlatforms = [ lib.systems.inspect.patterns.isAarch ];
+  };
+}
