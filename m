From: =?utf-8?q?Tr=C6=B0=C6=A1ng_Huy_Trung?= <truonghuytrung2001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mobsql: init at 0.9.0
Date: Sun, 18 Aug 2024 13:56:37 +0000
Message-ID: <335613.patch.dd80d6c145cc@nixpkgs.nixlore.dev>
In-Reply-To: <335613@nixpkgs.nixlore.dev>
References: <335613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335613/commits/dd80d6c145cced5b6a3f75dbe5871f03c6bf5833
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Nguyễn Gia Phong <cnx@loang.net>
---
 pkgs/by-name/mo/mobsql/package.nix | 51 ++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/mo/mobsql/package.nix

diff --git a/pkgs/by-name/mo/mobsql/package.nix b/pkgs/by-name/mo/mobsql/package.nix
new file mode 100644
index 000000000000..9332d56db5a2
--- /dev/null
+++ b/pkgs/by-name/mo/mobsql/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromSourcehut,
+  sqlite,
+}:
+
+buildGoModule rec {
+  pname = "mobsql";
+  version = "0.9.0";
+
+  src = fetchFromSourcehut {
+    owner = "~mil";
+    repo = "mobsql";
+    rev = "v${version}";
+    hash = "sha256-7zrM2vmaikyClNgHHO8OXmATNpJtH85/CDv/86vwzZU=";
+  };
+  vendorHash = "sha256-YqduGY9c4zRQscjqze3ZOAB8EYj+0/6V7NceRwLe3DY=";
+
+  buildInputs = [ sqlite ];
+
+  buildPhase = ''
+    runHook preBuild
+    go build -o $GOPATH/bin/mobsql\
+      -tags=sqlite_math_functions,libsqlite3 cli/*.go
+    runHook postBuild
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+    HOME=$TMPDIR go test -tags=sqlite_math_functions,libsqlite3 ./...
+    runHook postCheck
+  '';
+
+  meta = with lib; {
+    description = "GTFS to SQLite import utility";
+    longDescription = ''
+      Mobsql is a Go library and command-line application
+      which facilitates loading one or multiple Mobility Database
+      source GTFS feed archives into a SQLite database.
+      Its internal SQLite schema mirrors GTFS's spec but adds a feed_id field
+      to each table (thus allowing multiple feeds to be loaded
+      to the database simulatenously).
+    '';
+    homepage = "https://git.sr.ht/~mil/mobsql";
+    license = licenses.gpl3Plus;
+    maintainers = [ maintainers.McSinyx ];
+    mainProgram = "mobsql";
+    platforms = platforms.unix;
+  };
+}
