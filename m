From: "Simon Gardling" <titaniumtown@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] string-view-lite: init at 1.8.0
Date: Fri, 10 Jan 2025 18:37:15 +0000
Message-ID: <372723.patch.a436a9dd6d61@nixpkgs.nixlore.dev>
In-Reply-To: <372723@nixpkgs.nixlore.dev>
References: <372723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372723/commits/a436a9dd6d6164ccc7cdd28c82809856bf17551d
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/string-view-lite/package.nix | 38 ++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/st/string-view-lite/package.nix

diff --git a/pkgs/by-name/st/string-view-lite/package.nix b/pkgs/by-name/st/string-view-lite/package.nix
new file mode 100644
index 000000000000..afcb1354ef1d
--- /dev/null
+++ b/pkgs/by-name/st/string-view-lite/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "string-view-lite";
+  version = "1.8.0";
+
+  src = fetchFromGitHub {
+    owner = "martinmoene";
+    repo = "string-view-lite";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hXm3MLskeZzTegSj79dQV+VcwBatT1VIAUydjisd19U=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  doCheck = true;
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "v"; };
+  };
+
+  meta = {
+    description = "A C++17-like string_view for C++98, C++11 and later in a single-file header-only library";
+    homepage = "https://github.com/martinmoene/string-view-lite";
+    changelog = "https://github.com/martinmoene/string-view-lite/blob/v${finalAttrs.version}/CHANGES.txt";
+    license = lib.licenses.boost;
+    maintainers = with lib.maintainers; [ titaniumtown ];
+  };
+})
