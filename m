From: "syvb" <smitty@timescale.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.timescaledb_toolkit: run post-install script
Date: Tue, 03 Jun 2025 14:43:15 +0000
Message-ID: <413622.patch.4183008322cc@nixpkgs.nixlore.dev>
In-Reply-To: <413622@nixpkgs.nixlore.dev>
References: <413622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413622/commits/4183008322cc90e445af9e05fb50b9c1783d999d
X-GitHub-Login: syvb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix b/pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix
index 50ec99c21712..ebabe9c5bdf5 100644
--- a/pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix
+++ b/pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix
@@ -24,6 +24,10 @@
   cargoHash = "sha256-kyUpfNEXJ732VO6JDxU+dIoL57uWzG4Ff03/GnvsxLE=";
   buildAndTestSubdir = "extension";
 
+  postInstall = ''
+    cargo run --manifest-path ./tools/post-install/Cargo.toml -- --dir "$out"
+  '';
+
   passthru = {
     updateScript = nix-update-script { };
     tests = postgresql.pkgs.timescaledb.tests;
