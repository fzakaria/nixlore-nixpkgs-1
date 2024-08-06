From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] gitcs: init at 1.2.0
Date: Tue, 06 Aug 2024 17:10:43 +0000
Message-ID: <332765.patch.bbf1124513eb@nixpkgs.nixlore.dev>
In-Reply-To: <332765@nixpkgs.nixlore.dev>
References: <332765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332765/commits/bbf1124513eb642549fc7406cc8e98b01dd7526c
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/gi/gitcs/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/gi/gitcs/package.nix

diff --git a/pkgs/by-name/gi/gitcs/package.nix b/pkgs/by-name/gi/gitcs/package.nix
new file mode 100644
index 000000000000..eec5ebc7203b
--- /dev/null
+++ b/pkgs/by-name/gi/gitcs/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "gitcs";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "knbr13";
+    repo = "gitcs";
+    rev = "v${version}";
+    hash = "sha256-IyhVVRTKftZIzqMH5pBUMLPIk8bk0rVAxPKD6bABP68=";
+  };
+
+  vendorHash = "sha256-8yzPdVljnODOeI5yWh19BHsF4Pa9BWc49IwenMCVGZo=";
+
+  ldflags = [ "-s" ];
+
+  meta = with lib; {
+    description = "Scan local git repositories and generate a visual contributions graph";
+    changelog = "https://github.com/knbr13/gitcs/releases/tag/v${version}";
+    homepage = "https://github.com/knbr13/gitcs";
+    license = licenses.mit;
+    maintainers = with maintainers; [ phanirithvij ];
+    mainProgram = "gitcs";
+  };
+}
