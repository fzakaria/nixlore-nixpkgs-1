From: "Davis Davalos-DeLosh" <davis.davalos.delosh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] obsidian-export: init at 23.12.0
Date: Fri, 08 Dec 2023 21:01:18 +0000
Message-ID: <272989.patch.61ce21686d06@nixpkgs.nixlore.dev>
In-Reply-To: <272989@nixpkgs.nixlore.dev>
References: <272989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272989/commits/61ce21686d0647a568b756a7819c241ac7d5f757
X-GitHub-Login: Programmerino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obsidian-export/package.nix | 23 +++++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ob/obsidian-export/package.nix

diff --git a/pkgs/by-name/ob/obsidian-export/package.nix b/pkgs/by-name/ob/obsidian-export/package.nix
new file mode 100644
index 000000000000..5bb8b3123d4b
--- /dev/null
+++ b/pkgs/by-name/ob/obsidian-export/package.nix
@@ -0,0 +1,23 @@
+{ lib, rustPlatform, fetchFromGitHub }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "obsidian-export";
+  version = "23.12.0";
+
+  src = fetchFromGitHub {
+    owner = "zoni";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-r5G2XVV2F/Bt29gxuTZKX+KxH6RFa1hJNH3gSTi7yCU=";
+  };
+
+  cargoSha256 = "sha256-lkqoMFasHpfhmVd3dlYd/TKIBIDzqMbsxfigpeJq0w8=";
+
+  meta = with lib; {
+    description = "Rust library and CLI to export an Obsidian vault to regular Markdown";
+    homepage = "https://github.com/zoni/${pname}";
+    license = licenses.bsd2Patent;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ programmerino ];
+  };
+}
