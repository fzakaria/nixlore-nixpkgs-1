From: "chikoyeat" <manavrj.07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nakama: init at 3.19.0
Date: Sat, 01 Feb 2025 13:50:20 +0000
Message-ID: <378548.patch.c0d37e39bb9f@nixpkgs.nixlore.dev>
In-Reply-To: <378548@nixpkgs.nixlore.dev>
References: <378548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378548/commits/c0d37e39bb9fd3c0d0d319cc122509ac0f80f6f4
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #378491
---
 pkgs/servers/nakama/default.nix | 50 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/servers/nakama/default.nix

diff --git a/pkgs/servers/nakama/default.nix b/pkgs/servers/nakama/default.nix
new file mode 100644
index 000000000000..17400da8aeda
--- /dev/null
+++ b/pkgs/servers/nakama/default.nix
@@ -0,0 +1,50 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "nakama";
+  version = "3.19.0"; # Update this to latest stable version
+
+  src = fetchFromGitHub {
+    owner = "heroiclabs";
+    repo = "nakama";
+    rev = "v${version}";
+    hash = "sha256-x5gT/mYVaYdeor+U37z1MjJ6zmb7yep/2tVJYgGXPYo="; # Replace this with actual hash after first build attempt
+  };
+
+ vendorHash = null;
+
+  # Only build the main server package
+  subPackages = [ "." ];
+
+  # Skip console UI and development tools
+  excludedPackages = [
+    "build"
+    "console/openapi-gen-angular"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+  ];
+
+  # Nakama requires CockroachDB/Postgres for tests
+  doCheck = false;
+
+  # The console UI is embedded in the binary at build time
+  preBuild = ''
+    # Ensure the build directory exists
+    mkdir -p build
+  '';
+
+  meta = with lib; {
+    description = "Distributed server for social and realtime games and apps";
+    homepage = "https://heroiclabs.com/nakama/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ /* add yourself here */ ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c16d3533f94e..16114d43bbe3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4402,6 +4402,8 @@ with pkgs;
   pegasus-frontend = libsForQt5.callPackage ../games/pegasus-frontend {};
 
   pgbadger = perlPackages.callPackage ../tools/misc/pgbadger { };
+  
+  nakama = callPackage ../servers/nakama { };
 
   nifskope = libsForQt5.callPackage ../tools/graphics/nifskope { };
 
