From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-curl: init at 0.9
Date: Sat, 08 Mar 2025 23:54:19 +0000
Message-ID: <388325.patch.b201ed196cd7@nixpkgs.nixlore.dev>
In-Reply-To: <388325@nixpkgs.nixlore.dev>
References: <388325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388325/commits/b201ed196cd7e32d7ea92735bc0ade447e8edf7b
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/gu/guile-curl/package.nix | 45 ++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/gu/guile-curl/package.nix

diff --git a/pkgs/by-name/gu/guile-curl/package.nix b/pkgs/by-name/gu/guile-curl/package.nix
new file mode 100644
index 000000000000..a990544b7600
--- /dev/null
+++ b/pkgs/by-name/gu/guile-curl/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  guile,
+  pkg-config,
+  texinfo,
+  curl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "guile-curl";
+  version = "0.9";
+
+  src = fetchFromGitHub {
+    owner = "spk121";
+    repo = "guile-curl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nVA0cl4Oog3G+Ww0n0QMxJ66iqTn4VxrV+sqd6ACWl4=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    guile
+    pkg-config
+    texinfo
+  ];
+
+  buildInputs = [
+    guile
+    curl
+  ];
+
+  meta = {
+    description = "Bindings to cURL for GNU Guile";
+    homepage = "https://github.com/spk121/guile-curl";
+    changelog = "https://github.com/spk121/guile-curl/releases/tag/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    platforms = guile.meta.platforms;
+  };
+})
