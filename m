From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sarif-converter: init at 0.9.4
Date: Tue, 22 Apr 2025 16:21:33 +0000
Message-ID: <400882.patch.df948434d7a9@nixpkgs.nixlore.dev>
In-Reply-To: <400882@nixpkgs.nixlore.dev>
References: <400882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400882/commits/df948434d7a92a91908ffbaf29a94e02cac1b160
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sarif-converter/package.nix | 47 +++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/sa/sarif-converter/package.nix

diff --git a/pkgs/by-name/sa/sarif-converter/package.nix b/pkgs/by-name/sa/sarif-converter/package.nix
new file mode 100644
index 000000000000..19e6a50802d8
--- /dev/null
+++ b/pkgs/by-name/sa/sarif-converter/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitLab,
+  nix-update-script,
+  sarif-converter,
+  testers,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "sarif-converter";
+  version = "0.9.4";
+
+  src = fetchFromGitLab {
+    owner = "ignis-build";
+    repo = "sarif-converter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Q8L4C4mTJEfxASqrUAZlMoLx71/+nmP6mwW/vNFStTs=";
+  };
+
+  vendorHash = "sha256-vK+HhHlFWoWIrDEZzfRoqtJ3vKp0f4b8l8+LBlZuBJU=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  postInstall = ''
+    mv $out/bin/main $out/bin/sarif-converter
+  '';
+
+  passthru = {
+    tests.version = testers.testVersion {
+      package = sarif-converter;
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Convert from [SARIF](https://sarifweb.azurewebsites.net/) to GitLab Code Quality and SAST report";
+    homepage = "https://gitlab.com/ignis-build/sarif-converter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hexa ];
+    mainProgram = "sarif-converter";
+  };
+})
