From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liborbispkg-pkgtool: init at 0.3-unstable-2024-10-12
Date: Sat, 03 May 2025 03:09:02 +0000
Message-ID: <403798.patch.b0fbef3d1b00@nixpkgs.nixlore.dev>
In-Reply-To: <403798@nixpkgs.nixlore.dev>
References: <403798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403798/commits/b0fbef3d1b001c665c5300a16caae6af09ce2f64
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/liborbispkg-pkgtool/package.nix        | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/li/liborbispkg-pkgtool/package.nix

diff --git a/pkgs/by-name/li/liborbispkg-pkgtool/package.nix b/pkgs/by-name/li/liborbispkg-pkgtool/package.nix
new file mode 100644
index 000000000000..c901746957bc
--- /dev/null
+++ b/pkgs/by-name/li/liborbispkg-pkgtool/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildDotnetModule,
+  fetchFromGitHub,
+}:
+buildDotnetModule {
+  pname = "liborbispkg-pkgtool";
+  version = "0.3-unstable-2024-10-12";
+
+  src = fetchFromGitHub {
+    owner = "OpenOrbis";
+    repo = "LibOrbisPkg";
+    rev = "75616a28de0f49f05eeff872211e806fb6de3818";
+    hash = "sha256-ySlMzUfJ0IXi/NWbj53jqCRDNm9Xh4TuffyKhNh4wuM=";
+  };
+
+  projectFile = "PkgTool.Core/PkgTool.Core.csproj";
+
+  postFixup = ''
+    mv $out/bin/PkgTool.Core $out/bin/pkgtool
+  '';
+
+  meta = {
+    description = "Library, GUI, CLI for creating, inspecting, and modifying PS4 PKG, SFO, PFS, and related filetypes";
+    homepage = "https://github.com/OpenOrbis/LibOrbisPkg";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = [ lib.maintainers.ryand56 ];
+    mainProgram = "pkgtool";
+  };
+}
