From: "Eli Kogan-Wang" <elikowa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wip umami with @tecosaur
Date: Tue, 07 Jan 2025 19:13:26 +0000
Message-ID: <371889.patch.eedad3bb8a56@nixpkgs.nixlore.dev>
In-Reply-To: <371889@nixpkgs.nixlore.dev>
References: <371889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371889/commits/eedad3bb8a56f7b3c9ac6017e310c602fa05003d
X-GitHub-Login: elikoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/um/umami/package.nix | 87 +++++++++++++++++++++++++++++++
 1 file changed, 87 insertions(+)
 create mode 100644 pkgs/by-name/um/umami/package.nix

diff --git a/pkgs/by-name/um/umami/package.nix b/pkgs/by-name/um/umami/package.nix
new file mode 100644
index 000000000000..85f721ed5669
--- /dev/null
+++ b/pkgs/by-name/um/umami/package.nix
@@ -0,0 +1,87 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchYarnDeps
+, writeShellScript
+, yarnConfigHook
+, yarnBuildHook
+, nodejs
+, npmHooks
+, withPostgresql ? true, postgresql
+, prisma
+, openssl
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "umami";
+  version = "2.15.1";
+
+  nativeBuildInputs = [
+    yarnConfigHook
+    yarnBuildHook
+    nodejs
+    npmHooks.npmInstallHook
+    postgresql
+    prisma
+    openssl
+  ];
+
+  src = fetchFromGitHub {
+    owner = "mikecao";
+    repo = "umami";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-BYqIGxNJWeJxYV6qZH4nELffl5Yz4pftq30Bvp/tTNw=";
+  };
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = finalAttrs.src + "/yarn.lock";
+    hash = "sha256-fTvFqyU6CGxeFqC0QYT0G+RrwNwJWkTICY1TIk8ZmYE=";
+  };
+
+  env.CYPRESS_INSTALL_BINARY = "0";
+  env.NODE_ENV = "production";
+
+  preBuild = ''
+    cp -r db/postgresql prisma
+    prisma generate
+    echo "" > scripts/copy-db-files.js # doesn't work?
+
+    initdb -A trust $NIX_BUILD_TOP/postgres >/dev/null
+    postgres -D $NIX_BUILD_TOP/postgres -k $NIX_BUILD_TOP >/dev/null &
+    export PGHOST=$NIX_BUILD_TOP
+
+    echo "Waiting for PostgreSQL to be ready.."
+    while ! psql -l >/dev/null; do
+      sleep 0.1
+    done
+
+    psql -d postgres -tAc 'CREATE USER "umami"'
+    psql -d postgres -tAc 'CREATE DATABASE "umami" OWNER "umami"'
+    psql 'umami' -tAc "CREATE EXTENSION IF NOT EXISTS pg_trgm"
+    psql 'umami' -tAc "CREATE EXTENSION IF NOT EXISTS hstore"
+
+    # Create a temporary home dir to stop bundler from complaining
+    mkdir $NIX_BUILD_TOP/tmp_home
+    export HOME=$NIX_BUILD_TOP/tmp_home
+
+    # populate DATABASE_URL
+    export DATABASE_URL="postgres://umami:umami@$NIX_BUILD_TOP"
+  '';
+
+  postInstall = let
+    run-script = writeShellScript "run" ''
+      npm run start-docker
+    '';
+  in
+    ''
+    makeWrapper ${run-script} $out/run-umami --set NODE_ENV production
+  '';
+
+  meta = with lib; {
+    description = "simple, easy to use, self-hosted web analytics solution";
+    homepage = "https://umami.is/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+  };
+}
+)
