From: "oluceps" <secinia@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cproxy: init at 4.2.2
Date: Mon, 24 Feb 2025 14:43:26 +0000
Message-ID: <384784.patch.5dff09858ab1@nixpkgs.nixlore.dev>
In-Reply-To: <384784@nixpkgs.nixlore.dev>
References: <384784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384784/commits/5dff09858ab1f61fcc53fd3dc3ab31dd07f0a9e3
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/cp/cproxy/package.nix | 31 ++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/cp/cproxy/package.nix

diff --git a/pkgs/by-name/cp/cproxy/package.nix b/pkgs/by-name/cp/cproxy/package.nix
new file mode 100644
index 000000000000..094161f8fa55
--- /dev/null
+++ b/pkgs/by-name/cp/cproxy/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cproxy";
+  version = "4.2.2";
+
+  src = fetchFromGitHub {
+    owner = "NOBLES5E";
+    repo = "cproxy";
+    tag = "v${version}";
+    hash = "sha256-WU2goAiTPE8cTK3dDSX+RHvVBoY5QMBTZc1bu8ZOQn8=";
+  };
+
+  cargoHash = "sha256-MTBaraHZ60QhgaQn95pmFb23nC6D+KLWAmS186qyaFg=";
+  useFetchCargoVendor = true;
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Easy per application transparent proxy built on cgroup";
+    homepage = "https://github.com/NOBLES5E/cproxy";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ oluceps ];
+    mainProgram = "cproxy";
+    platforms = lib.platforms.linux;
+  };
+}
