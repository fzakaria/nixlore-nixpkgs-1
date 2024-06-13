From: "trungtruong1" <truonghuytrung2001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mobroute: init at 0.5.0
Date: Thu, 13 Jun 2024 15:33:43 +0000
Message-ID: <319598.patch.abb144839fb0@nixpkgs.nixlore.dev>
In-Reply-To: <319598@nixpkgs.nixlore.dev>
References: <319598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319598/commits/abb144839fb0490f2e61e4e4792236b75b117352
X-GitHub-Login: trungtruong1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mobroute/package.nix | 44 ++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/mo/mobroute/package.nix

diff --git a/pkgs/by-name/mo/mobroute/package.nix b/pkgs/by-name/mo/mobroute/package.nix
new file mode 100644
index 000000000000..b20043417764
--- /dev/null
+++ b/pkgs/by-name/mo/mobroute/package.nix
@@ -0,0 +1,44 @@
+{ lib
+, buildGoModule
+, fetchFromSourcehut
+}:
+
+buildGoModule rec {
+  pname = "mobroute";
+  version = "0.5.0";
+
+  src = fetchFromSourcehut {
+    owner = "~mil";
+    repo = "mobroute";
+    rev = "v${version}";
+    hash = "sha256-2NDZbv3jDM9INl/ZteSL6ege1vRhaeO5LYGBEMuSrmg=";
+  };
+
+  proxyVendor = true;
+
+  vendorHash = "sha256-meOYwLTkBAq7G0r9H5GtaT78Ztlxgo3Sfis/qwdC2dQ=";
+
+  buildPhase = ''
+    runHook preBuild
+    go build -o $GOPATH/bin/${pname} -tags=sqlite_math_functions -buildvcs=false cli/mobroutecli.go
+    runHook postBuild
+  '';
+
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+    go test -failfast -p 1 -v -tags=sqlite_math_functions -buildvcs=false ./...
+  '';
+
+  meta = with lib; {
+    description = "General purpose public transportation router";
+    homepage = "https://git.sr.ht/~mil/mobroute";
+    license = licenses.gpl3Plus;
+    maintainers = [ maintainers.trungtruong1 ];
+    mainProgram = "mobroute";
+    platforms = platforms.unix;
+  };
+}
