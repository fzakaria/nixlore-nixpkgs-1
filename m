From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treefmt: add passthru runtimeInputs
Date: Mon, 21 Apr 2025 15:42:40 +0000
Message-ID: <400545.patch.aff74c72281a@nixpkgs.nixlore.dev>
In-Reply-To: <400545@nixpkgs.nixlore.dev>
References: <400545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400545/commits/aff74c72281afce48854dad77907d3ceaff7b8b3
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/treefmt/with-config.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tr/treefmt/with-config.nix b/pkgs/by-name/tr/treefmt/with-config.nix
index 9d3f73c1e6b2..bf139f07d9dd 100644
--- a/pkgs/by-name/tr/treefmt/with-config.nix
+++ b/pkgs/by-name/tr/treefmt/with-config.nix
@@ -14,6 +14,7 @@ runCommand name
     nativeBuildInputs = [ makeBinaryWrapper ];
     treefmtExe = lib.getExe treefmt;
     binPath = lib.makeBinPath runtimeInputs;
+    passthru = { inherit runtimeInputs; };
     configFile = treefmt.buildConfig {
       # Wrap user's modules with a default file location
       _file = "<treefmt.withConfig settings arg>";
