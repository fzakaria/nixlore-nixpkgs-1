From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgcopydb: init at 0.15
Date: Sat, 13 Jan 2024 16:46:46 +0000
Message-ID: <280765.patch.d49258bc6c2d@nixpkgs.nixlore.dev>
In-Reply-To: <280765@nixpkgs.nixlore.dev>
References: <280765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280765/commits/d49258bc6c2d2560a0af8658addd1fff7f3cb769
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgcopydb/package.nix | 66 ++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/pg/pgcopydb/package.nix

diff --git a/pkgs/by-name/pg/pgcopydb/package.nix b/pkgs/by-name/pg/pgcopydb/package.nix
new file mode 100644
index 000000000000..b65d5ca77b09
--- /dev/null
+++ b/pkgs/by-name/pg/pgcopydb/package.nix
@@ -0,0 +1,66 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, libkrb5
+, openssl
+, pam
+, pkg-config
+, postgresql
+, readline
+, sqlite
+, testers
+, zlib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pgcopydb";
+  version = "0.15";
+
+  src = fetchFromGitHub {
+    owner = "dimitri";
+    repo = "pgcopydb";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-m9iIF8h6V3wWLUQuPntXtRAh16RrmR3uqZZIljGCY08=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libkrb5
+    openssl
+    postgresql
+    readline
+    sqlite
+    zlib
+  ] ++ lib.optionals stdenv.isLinux [
+    pam
+  ];
+
+  hardeningDisable = [ "format" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D -t $out/bin/ src/bin/pgcopydb/pgcopydb
+
+    runHook postInstall
+  '';
+
+  passthru.tests = {
+    version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
+  meta = with lib; {
+    description = "Copy a Postgres database to a target Postgres server (pg_dump | pg_restore on steroids";
+    homepage = "https://github.com/dimitri/pgcopydb";
+    changelog = "https://github.com/dimitri/pgcopydb/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = licenses.postgresql;
+    maintainers = with maintainers; [ marsam ];
+    mainProgram = "pgcopydb";
+    platforms = platforms.all;
+  };
+})
