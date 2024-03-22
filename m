From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] chirpstack-rest-api: init at 4.9.0
Date: Fri, 22 Mar 2024 23:59:02 +0000
Message-ID: <298209.patch.a75481e185c8@nixpkgs.nixlore.dev>
In-Reply-To: <298209@nixpkgs.nixlore.dev>
References: <298209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298209/commits/a75481e185c89e5ba6ba699fc3f142ec155b425c
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ch/chirpstack-rest-api/package.nix        | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ch/chirpstack-rest-api/package.nix

diff --git a/pkgs/by-name/ch/chirpstack-rest-api/package.nix b/pkgs/by-name/ch/chirpstack-rest-api/package.nix
new file mode 100644
index 000000000000..fcc79a88e32c
--- /dev/null
+++ b/pkgs/by-name/ch/chirpstack-rest-api/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  gitUpdater,
+}:
+buildGoModule rec {
+  pname = "chirpstack-rest-api";
+  version = "4.9.0";
+
+  src = fetchFromGitHub {
+    owner = "chirpstack";
+    repo = "chirpstack-rest-api";
+    rev = "v${version}";
+    hash = "sha256-mL0p5gRSnCoQlYF0DyOt9FHW/jtNnl5hI+o8oJvJsT8=";
+  };
+
+  vendorHash = "sha256-thEoNN5j9frdb0KODZUkfQXGsrYwUCRcN74jwuXufU8=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=v${version}"
+  ];
+
+  doCheck = false;
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = {
+    description = "ChirpStack gRPC API to REST proxy";
+    homepage = "https://www.chirpstack.io/";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.stv0g ];
+    mainProgram = "chirpstack-rest-api";
+  };
+}
