From: "Max Guppy" <theonly@mrcat.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tinyrange: init at 0.3.2
Date: Thu, 10 Apr 2025 00:10:22 +0000
Message-ID: <397534.patch.8a3723817b26@nixpkgs.nixlore.dev>
In-Reply-To: <397534@nixpkgs.nixlore.dev>
References: <397534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397534/commits/8a3723817b260d1e9f554ccbfc0d16a69934eef3
X-GitHub-Login: TheOnlyMrCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinyrange/package.nix | 48 +++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ti/tinyrange/package.nix

diff --git a/pkgs/by-name/ti/tinyrange/package.nix b/pkgs/by-name/ti/tinyrange/package.nix
new file mode 100644
index 000000000000..df9d7d5a685b
--- /dev/null
+++ b/pkgs/by-name/ti/tinyrange/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  makeWrapper,
+  qemu,
+}:
+buildGoModule (finalAttrs: {
+  pname = "tinyrange";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "tinyrange";
+    repo = "tinyrange";
+    tag = "v${finalAttrs.version}";
+
+    hash = "sha256-p3zJPammXWCJTsPZpK435inHA6W9CMk0394jXoXKK5g=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  vendorHash = "sha256-K2aHB0t+lkO0DJoJ60OcPKa+v3WMeaD0LyxaZXX3U6M=";
+
+  env.CGO_ENABLED = 0;
+
+  # Remove the experimental directory; it messes with the build
+  postPatch = ''
+    rm -rf experimental
+  '';
+
+  subPackages = [
+    "cmd/tinyrange_qemu"
+    ""
+  ];
+
+  postFixup = ''
+    wrapProgram $out/bin/tinyrange --prefix PATH : ${lib.makeBinPath [ qemu ]}
+  '';
+
+  meta = {
+    description = "Light-weight scriptable orchestration system for building and running virtual machines";
+    homepage = "https://github.com/tinyrange/tinyrange";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.theonlymrcat ];
+    mainProgram = "tinyrange";
+    platforms = lib.platforms.unix;
+  };
+})
