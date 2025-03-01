From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pgscv: init at 0.13.0
Date: Sat, 01 Mar 2025 11:28:52 +0000
Message-ID: <386064.patch.7cc85f9cf8ca@nixpkgs.nixlore.dev>
In-Reply-To: <386064@nixpkgs.nixlore.dev>
References: <386064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386064/commits/7cc85f9cf8ca8210cf70abc369de01110606c143
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgscv/package.nix | 43 +++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/pg/pgscv/package.nix

diff --git a/pkgs/by-name/pg/pgscv/package.nix b/pkgs/by-name/pg/pgscv/package.nix
new file mode 100644
index 000000000000..f5a7de029f86
--- /dev/null
+++ b/pkgs/by-name/pg/pgscv/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "pgscv";
+  version = "0.13.0";
+
+  src = fetchFromGitHub {
+    owner = "CHERTS";
+    repo = "pgscv";
+    tag = "v${version}";
+    hash = "sha256-6qhJZHyVtEI4+pqi0dgagDC2RaISV9g/ygrezJO57Sk=";
+  };
+
+  vendorHash = "sha256-KahDpLwk+6KXaIfvjr7+nkFuEV4Dw3pyshkJ5XUEdUg=";
+
+  ldflags = [
+    "-X=main.appName=pgscv"
+    "-X=main.gitTag=${src.tag}"
+    "-X=main.gitCommit=${src.tag}"
+    "-X=main.gitBranch=${src.tag}"
+  ];
+
+  # tests rely on a pretty complex Postgres setup
+  doCheck = false;
+
+  postInstall = ''
+    mv $out/bin/{cmd,pgscv}
+  '';
+
+  meta = {
+    description = "PgSCV is a PostgreSQL ecosystem metrics collector";
+    homepage = "https://github.com/CHERTS/pgscv/";
+    changelog = "https://github.com/CHERTS/pgscv/releases/${version}";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ k900 ];
+    mainProgram = "pgscv";
+  };
+}
