From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] perfetto: init at 47.0
Date: Thu, 19 Sep 2024 21:10:06 +0000
Message-ID: <343122.patch.82aab9a686f2@nixpkgs.nixlore.dev>
In-Reply-To: <343122@nixpkgs.nixlore.dev>
References: <343122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343122/commits/82aab9a686f2b960e50ed7850481ad7dcb1b21a1
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/perfetto/package.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/pe/perfetto/package.nix

diff --git a/pkgs/by-name/pe/perfetto/package.nix b/pkgs/by-name/pe/perfetto/package.nix
new file mode 100644
index 000000000000..951adfab90e2
--- /dev/null
+++ b/pkgs/by-name/pe/perfetto/package.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  meson,
+  ninja,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "perfetto";
+  version = "47.0";
+
+  src = fetchgit {
+    url = "https://android.googlesource.com/platform/external/perfetto";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-bKcgWK3Wf5ku1oOZ5iduSTsHyu3Nzegle3yDUpURsLQ=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+  ];
+})
