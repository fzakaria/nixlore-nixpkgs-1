From: "uncenter" <47499684+uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cvtek: init at 0-unstable-2024-06-08
Date: Thu, 25 Jul 2024 18:46:08 +0000
Message-ID: <329972.patch.9ad2d189fe8e@nixpkgs.nixlore.dev>
In-Reply-To: <329972@nixpkgs.nixlore.dev>
References: <329972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329972/commits/9ad2d189fe8e3d02e20e79bbab6277b3d7a184f6
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cv/cvtek/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/cv/cvtek/package.nix

diff --git a/pkgs/by-name/cv/cvtek/package.nix b/pkgs/by-name/cv/cvtek/package.nix
new file mode 100644
index 000000000000..9d5d0a97b767
--- /dev/null
+++ b/pkgs/by-name/cv/cvtek/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+let
+  version = "0-unstable-2024-06-08";
+in
+rustPlatform.buildRustPackage {
+  pname = "cvtek";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "varbhat";
+    repo = "cvtek";
+    rev = "2996a3ae21b7a78331b567dccf84ecbe68e6a469";
+    hash = "sha256-39ul4c7o8YiOczHcqZ567dAqBFx1z1IafHUwMuUHg0o=";
+  };
+
+  cargoHash = "sha256-LQJP34RW+tBGwQe9Azezc0YHDsyfb2IyvhrC0r0rnds=";
+
+  meta = {
+    description = "Craft your Resume/CV using TOML";
+    homepage = "https://github.com/varbhat/cvtek";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ uncenter ];
+    mainProgram = "cvtek";
+  };
+}
