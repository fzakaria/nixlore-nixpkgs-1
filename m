From: "imad.nyc" <me@imad.nyc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svlangserver: init
Date: Sun, 03 Mar 2024 04:45:43 +0000
Message-ID: <292950.patch.16e23ba2b7db@nixpkgs.nixlore.dev>
In-Reply-To: <292950@nixpkgs.nixlore.dev>
References: <292950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292950/commits/16e23ba2b7dbe21a418834e307d9534354d4f975
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

svlangserver: init

svlangserver: updated paths and added description

svlangserver: removed unnecessary comments
---
 pkgs/by-name/sv/svlangserver/package.nix | 25 ++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/sv/svlangserver/package.nix

diff --git a/pkgs/by-name/sv/svlangserver/package.nix b/pkgs/by-name/sv/svlangserver/package.nix
new file mode 100644
index 000000000000..2302940e564f
--- /dev/null
+++ b/pkgs/by-name/sv/svlangserver/package.nix
@@ -0,0 +1,25 @@
+{ lib, buildNpmPackage, fetchFromGitHub }:
+
+buildNpmPackage rec {
+  pname = "svlangserver";
+  version = "0.3.5";
+
+  src = fetchFromGitHub {
+    owner = "imc-trading";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-CkcKyC2W6NBvxkwYDVHpBF5T2NMiiDVVwR1mftEks54=";
+  };
+
+  npmDepsHash = "sha256-XovXh3weLh7xO96chlYwkqUnzganjLmKcUsAdBhA060=";
+
+  npmPackFlags = [ "--ignore-scripts" ];
+
+  meta = with lib; {
+    description = "A language server for systemverilog that has been tested to work with coc.nvim, VSCode, Sublime Text 4, emacs, and Neovim.";
+    homepage = "https://github.com/imc-trading/svlangserver";
+    license = licenses.mit;
+    maintainers = with maintainers; [ imadnyc ];
+  };
+}
+
