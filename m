From: "Markus Nyman" <markus@nyman.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fyi: init at 1.0.4
Date: Wed, 07 Aug 2024 09:48:10 +0000
Message-ID: <332964.patch.b83ad8ea1e52@nixpkgs.nixlore.dev>
In-Reply-To: <332964@nixpkgs.nixlore.dev>
References: <332964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332964/commits/b83ad8ea1e52f482e0bab4e4215a775ab9004a54
X-GitHub-Login: marnym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fy/fyi/package.nix | 43 +++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/fy/fyi/package.nix

diff --git a/pkgs/by-name/fy/fyi/package.nix b/pkgs/by-name/fy/fyi/package.nix
new file mode 100644
index 000000000000..cf6cc59ddc40
--- /dev/null
+++ b/pkgs/by-name/fy/fyi/package.nix
@@ -0,0 +1,43 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitea,
+  pkg-config,
+  meson,
+  ninja,
+  dbus,
+  scdoc,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fyi";
+  version = "1.0.4";
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "dnkl";
+    repo = "fyi";
+    rev = finalAttrs.version;
+    hash = "sha256-UGkShHziREQTkQUlbFXT1144BiBApFVbCvu5A1DuoMI=";
+  };
+
+  depsBuildBuild = [ pkg-config ];
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+    scdoc
+  ];
+
+  buildInputs = [ dbus ];
+
+  meta = {
+    changelog = "https://codeberg.org/dnkl/fyi/releases/tag/${finalAttrs.version}";
+    description = "Command line utility to create desktop notifications";
+    homepage = "https://codeberg.org/dnkl/fyi";
+    license = [ lib.licenses.mit ];
+    mainProgram = "fyi";
+    maintainers = with lib.maintainers; [ marnym ];
+    platforms = lib.platforms.linux;
+  };
+})
