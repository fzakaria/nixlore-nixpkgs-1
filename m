From: "Luiz Ferraz" <luiz@lferraz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] turso-cli: Use ldflags to set the version instead of embedding
Date: Tue, 17 Oct 2023 22:08:02 +0000
Message-ID: <261729.patch.5d77e9448a69@nixpkgs.nixlore.dev>
In-Reply-To: <261729@nixpkgs.nixlore.dev>
References: <261729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261729/commits/5d77e9448a69d98a2b919d444d5f8111efc2875c
X-GitHub-Login: Fryuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/turso-cli/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/turso-cli/default.nix b/pkgs/development/tools/turso-cli/default.nix
index 3fde1157181f..ed1655cbd793 100644
--- a/pkgs/development/tools/turso-cli/default.nix
+++ b/pkgs/development/tools/turso-cli/default.nix
@@ -21,12 +21,9 @@ buildGo121Module rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  # Build with production code
-  tags = ["prod"];
-  # Include version for `turso --version` reporting
-  preBuild = ''
-    echo "v${version}" > internal/cmd/version.txt
-  '';
+  ldflags = [
+    "-X github.com/tursodatabase/turso-cli/internal/cmd.version=v${version}"
+  ];
 
   preCheck = ''
     export HOME=$(mktemp -d)
