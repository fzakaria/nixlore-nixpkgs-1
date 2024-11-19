From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 86/93] libretro.vba-m: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:44 +0000
Message-ID: <357228.patch.55c673765c27@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/55c673765c27ee35c4747c007023fd3f8450b031
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores/vba-m.nix       | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/vba-m.nix

diff --git a/pkgs/applications/emulators/retroarch/cores/vba-m.nix b/pkgs/applications/emulators/retroarch/cores/vba-m.nix
new file mode 100644
index 000000000000..5b50f4d9a094
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/vba-m.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "vbam";
+  version = "unstable-2024-10-21";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "vbam-libretro";
+    rev = "379dd97301458a51fb69dd93ba21b64f81e01ef2";
+    hash = "sha256-UbXSHdKfa91MpcYityo+aILbI0DfkLqZh8YfGcRx/BI=";
+  };
+
+  makefile = "Makefile";
+  preBuild = "cd src/libretro";
+
+  meta = {
+    description = "VBA-M libretro port";
+    homepage = "https://github.com/libretro/vbam-libretro";
+    license = lib.licenses.gpl2Only;
+  };
+}
