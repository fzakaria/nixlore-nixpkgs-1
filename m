From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdbook-tools: init at 0.1.2
Date: Wed, 17 Apr 2024 16:42:44 +0000
Message-ID: <304836.patch.5f085b48fb3a@nixpkgs.nixlore.dev>
In-Reply-To: <304836@nixpkgs.nixlore.dev>
References: <304836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304836/commits/5f085b48fb3ade989164daa53f087acb24184ba8
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/md/mdbook-tools/package.nix | 26 ++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/md/mdbook-tools/package.nix

diff --git a/pkgs/by-name/md/mdbook-tools/package.nix b/pkgs/by-name/md/mdbook-tools/package.nix
new file mode 100644
index 000000000000..705256386d9e
--- /dev/null
+++ b/pkgs/by-name/md/mdbook-tools/package.nix
@@ -0,0 +1,26 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "mdbook-tools";
+  version = "0.1.2";
+
+  src = fetchFromGitHub {
+    owner = "mcmah309";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-AQShxdXViRS7em9afIpxsS/pCrpXyT72p5K02sWicyw=";
+  };
+
+  cargoHash = "sha256-fyFQXMmG4GtXxR2c8YMHTdpd12vMOmMUO9vpaNe0sUY=";
+
+  meta = {
+    description = "A flexible CLI tool for organizing files and creating mdBooks";
+    homepage = "https://github.com/mcmah309/mdbook-tools";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ matthiasbeyer ];
+    mainProgram = "mdbook-tools";
+  };
+}
