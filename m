From: =?utf-8?q?Danilo_B=C3=BCrger?= <danilo.buerger@helsing.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buffrs: init at 0.9.0
Date: Mon, 07 Apr 2025 16:31:40 +0000
Message-ID: <396852.patch.98ec4b1a824d@nixpkgs.nixlore.dev>
In-Reply-To: <396852@nixpkgs.nixlore.dev>
References: <396852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396852/commits/98ec4b1a824dcba01fd65ac8de8082d9f2ead662
X-GitHub-Login: danilobuerger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Pierre-Etienne Meunier <pe@pijul.org>
---
 pkgs/by-name/bu/buffrs/package.nix | 37 ++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/bu/buffrs/package.nix

diff --git a/pkgs/by-name/bu/buffrs/package.nix b/pkgs/by-name/bu/buffrs/package.nix
new file mode 100644
index 000000000000..0b17c5e9d2cd
--- /dev/null
+++ b/pkgs/by-name/bu/buffrs/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "buffrs";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "helsing-ai";
+    repo = "buffrs";
+    tag = "v${version}";
+    hash = "sha256-c9GjSqVp2wEFgoy8j+Gy5FA3SG4JYEfeSwPWjW81w3Y=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-E7kskULt2eOY+mZjh6jAftj8ciExUF7d1z1pePTBzvQ=";
+
+  # Disabling tests meant to work over the network, as they will fail
+  # inside the builder.
+  checkFlags = [
+    "--skip=cmd::install::upgrade::fixture"
+    "--skip=cmd::publish::lib::fixture"
+    "--skip=cmd::publish::local::fixture"
+    "--skip=cmd::tuto::fixture"
+  ];
+
+  meta = {
+    description = "Modern protobuf package management";
+    homepage = "https://github.com/helsing-ai/buffrs";
+    license = lib.licenses.asl20;
+    mainProgram = "buffrs";
+    maintainers = with lib.maintainers; [ danilobuerger ];
+  };
+}
