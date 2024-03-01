From: "Valentin" <me@valentin.red>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sql-migrate: init at 1.6.1
Date: Fri, 01 Mar 2024 13:31:09 +0000
Message-ID: <292579.patch.99e38499cbb5@nixpkgs.nixlore.dev>
In-Reply-To: <292579@nixpkgs.nixlore.dev>
References: <292579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292579/commits/99e38499cbb5d2c8fc24c51da8fce421414207d5
X-GitHub-Login: knownasred
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sql-migrate/package.nix | 35 +++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/sq/sql-migrate/package.nix

diff --git a/pkgs/by-name/sq/sql-migrate/package.nix b/pkgs/by-name/sq/sql-migrate/package.nix
new file mode 100644
index 000000000000..aedf975027aa
--- /dev/null
+++ b/pkgs/by-name/sq/sql-migrate/package.nix
@@ -0,0 +1,35 @@
+{ stdenv
+, lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "sql-migrate";
+  version = "1.6.1";
+
+  src = fetchFromGitHub {
+    owner = "rubenv";
+    repo = "sql-migrate";
+    rev = "v${version}";
+    hash = "sha256-l9HW8L9khr+UfxlhH9z2mrzjemlqRbnnM7rPsf9SCtg=";
+  };
+
+  vendorHash = "sha256-GDM2YAqLkkmfOJShBbPpxS0Zs3zOK4yCfTCjohSGNIM=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    homepage = "https://github.com/rubenv/sql-migrate";
+    description = "SQL schema migration tool for Go programs";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      valentin-ricard
+    ];
+  };
+}
