From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lexbor: init at 2.4.0
Date: Tue, 15 Jul 2025 18:20:53 +0000
Message-ID: <425524.patch.0f71d14cdb57@nixpkgs.nixlore.dev>
In-Reply-To: <425524@nixpkgs.nixlore.dev>
References: <425524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425524/commits/0f71d14cdb57160c829eb8d2ae113f859126a523
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lexbor/package.nix | 32 ++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/le/lexbor/package.nix

diff --git a/pkgs/by-name/le/lexbor/package.nix b/pkgs/by-name/le/lexbor/package.nix
new file mode 100644
index 000000000000..e88ad0b9e96b
--- /dev/null
+++ b/pkgs/by-name/le/lexbor/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lexbor";
+  version = "2.4.0";
+
+  src = fetchFromGitHub {
+    owner = "lexbor";
+    repo = "lexbor";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wsm+2L2ar+3LGyBXl39Vp9l1l5JONWvO0QbI87TDfWM=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = {
+    description = "Lexbor is development of an open source HTML Renderer library";
+    homepage = "https://github.com/lexbor/lexbor";
+    changelog = "https://github.com/lexbor/lexbor/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "lexbor";
+    platforms = lib.platforms.all;
+  };
+})
