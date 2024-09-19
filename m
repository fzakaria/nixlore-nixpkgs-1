From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] percetto: init at 0.1.6
Date: Thu, 19 Sep 2024 21:10:07 +0000
Message-ID: <343122.patch.d0d4aae8da3b@nixpkgs.nixlore.dev>
In-Reply-To: <343122@nixpkgs.nixlore.dev>
References: <343122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343122/commits/d0d4aae8da3bcd06e5a6cf4c3d10965804d5487e
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/percetto/package.nix | 42 ++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/pe/percetto/package.nix

diff --git a/pkgs/by-name/pe/percetto/package.nix b/pkgs/by-name/pe/percetto/package.nix
new file mode 100644
index 000000000000..90e14c9c190d
--- /dev/null
+++ b/pkgs/by-name/pe/percetto/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  perfetto,
+}:
+
+let
+  perfetto_old = perfetto.overrideAttrs (oldAttrs: {
+    version = "22.1"; # Version can be found at: https://github.com/olvaffe/percetto/blob/<tag>/subprojects/perfetto.wrap#L5
+
+    src = oldAttrs.src.overrideAttrs {
+      hash = "sha256-yGIzlIlybM73lsuVK4RhzGnSuJMES3bVETPjWfhA208=";
+    };
+  });
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "percetto";
+  version = "0.1.6";
+
+  src = fetchFromGitHub {
+    owner = "olvaffe";
+    repo = "percetto";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-a8ScDj+TwmUc4IANPLgwdGv0QiezW4mDHxPzjzkek0c=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+  ];
+  buildInputs = [ perfetto_old ];
+
+  mesonFlags = [
+    (lib.mesonOption "perfetto-sdk" "${perfetto_old.src}/sdk")
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=redundant-move";
+})
