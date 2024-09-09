From: "kinzoku-dev" <kinzoku@the-nebula.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tomlq: init at 0.1.6
Date: Mon, 09 Sep 2024 00:21:22 +0000
Message-ID: <340634.patch.253d76b8f418@nixpkgs.nixlore.dev>
In-Reply-To: <340634@nixpkgs.nixlore.dev>
References: <340634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340634/commits/253d76b8f418a466211593b004abf22a27a70272
X-GitHub-Login: kinzokudev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/by-name/to/tomlq/package.nix

Co-authored-by: Bot_wxt1221 <3264117476@qq.com>

Update pkgs/by-name/to/tomlq/package.nix

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>

Update package.nix
---
 pkgs/by-name/to/tomlq/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/to/tomlq/package.nix

diff --git a/pkgs/by-name/to/tomlq/package.nix b/pkgs/by-name/to/tomlq/package.nix
new file mode 100644
index 000000000000..67dd3a2db966
--- /dev/null
+++ b/pkgs/by-name/to/tomlq/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "tomlq";
+  version = "0.1.6";
+
+  src = fetchFromGitHub {
+    owner = "cryptaliagy";
+    repo = "tomlq";
+    rev = "refs/tags/${version}";
+    hash = "sha256-g8xjz8qCTiulTwcEbLTHYldw4PI+4ZfCOMJs+J6L1C4=";
+  };
+
+  cargoHash = "sha256-/cepTVJoBM1LYZkFpH9UCvE74cSszHDaeThsZksQ1P8=";
+
+  meta = {
+    description = "Tool for getting data from TOML files on the command line";
+    homepage = "https://github.com/cryptaliagy/tomlq";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kinzoku ];
+    mainProgram = "tq";
+  };
+}
