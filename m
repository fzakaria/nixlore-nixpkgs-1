From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] gomtree: init at 0.5.4
Date: Tue, 06 Aug 2024 17:10:40 +0000
Message-ID: <332765.patch.40b1c6978ddb@nixpkgs.nixlore.dev>
In-Reply-To: <332765@nixpkgs.nixlore.dev>
References: <332765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332765/commits/40b1c6978ddbf985161cc2d6a64895b6cdefbbeb
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tests disabled but binary works as expected

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>

Update pkgs/by-name/go/go-mtree/package.nix

Co-authored-by: Paul Meyer
<49727155+katexochen@users.noreply.github.com>

Update pkgs/by-name/go/go-mtree/package.nix

Co-authored-by: Paul Meyer
<49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/go/gomtree/package.nix | 38 +++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/go/gomtree/package.nix

diff --git a/pkgs/by-name/go/gomtree/package.nix b/pkgs/by-name/go/gomtree/package.nix
new file mode 100644
index 000000000000..3e06b58fad51
--- /dev/null
+++ b/pkgs/by-name/go/gomtree/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "gomtree";
+  version = "0.5.4";
+
+  src = fetchFromGitHub {
+    owner = "vbatts";
+    repo = "go-mtree";
+    rev = "v${version}";
+    hash = "sha256-MDX16z4H1fyuV5atEsZHReJyvC+MRdeA54DORCFtpqI=";
+  };
+
+  vendorHash = null;
+
+  # test fails with nix due to ro file system
+  checkFlags = [ "-skip=^TestXattr$" ];
+
+  subPackages = [ "cmd/gomtree" ];
+
+  ldflags = [
+    "-s"
+    "-X main.Version=${version}"
+  ];
+
+  meta = with lib; {
+    description = "File systems verification utility and library, in likeness of mtree(8)";
+    changelog = "https://github.com/vbatts/go-mtree/releases/tag/v${version}";
+    homepage = "https://github.com/vbatts/go-mtree";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ phanirithvij ];
+    mainProgram = "gomtree";
+  };
+}
