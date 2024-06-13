From: "trungtruong1" <truonghuytrung2001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mobsql: init at 0.5.0
Date: Thu, 13 Jun 2024 15:33:44 +0000
Message-ID: <319598.patch.1c0273b58f07@nixpkgs.nixlore.dev>
In-Reply-To: <319598@nixpkgs.nixlore.dev>
References: <319598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319598/commits/1c0273b58f071d79e20cd77f53b3cad651248bfc
X-GitHub-Login: trungtruong1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mobsql/package.nix | 44 ++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/mo/mobsql/package.nix

diff --git a/pkgs/by-name/mo/mobsql/package.nix b/pkgs/by-name/mo/mobsql/package.nix
new file mode 100644
index 000000000000..f0f368fed3bc
--- /dev/null
+++ b/pkgs/by-name/mo/mobsql/package.nix
@@ -0,0 +1,44 @@
+{ lib
+, buildGoModule
+, fetchFromSourcehut
+}:
+
+buildGoModule rec {
+  pname = "mobsql";
+  version = "0.5.0";
+
+  src = fetchFromSourcehut {
+    owner = "~mil";
+    repo = "mobsql";
+    rev = "v${version}";
+    hash = "sha256-OKwl9SudYUGAjR8l3y7BCSmCIuDo7IKosh02TedLvnQ=";
+  };
+
+  proxyVendor = true;
+
+  vendorHash = "sha256-4Ajo9+MOHh8sew0380kEl4i29UaF7bMm83WomcExH80=";
+
+  buildPhase = ''
+    runHook preBuild
+    go build -o $GOPATH/bin/${pname} -tags=sqlite_math_functions cli/mobsqlcli.go
+    runHook postBuild
+  '';
+
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+    go test -v ./...
+  '';
+
+  meta = with lib; {
+    description = "Load Mobility Databases source GTFS feed archives into a SQLite database";
+    homepage = "https://git.sr.ht/~mil/mobsql";
+    license = licenses.gpl3Plus;
+    maintainers = [ maintainers.trungtruong1 ];
+    mainProgram = "mobsql";
+    platforms = platforms.unix;
+  };
+}
