From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] harlequin: mark broken with textual 3.0.0+
Date: Fri, 28 Mar 2025 11:59:29 +0000
Message-ID: <393988.patch.7b1fbe85cdde@nixpkgs.nixlore.dev>
In-Reply-To: <393988@nixpkgs.nixlore.dev>
References: <393988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393988/commits/7b1fbe85cddefe7acee0d25fee08d86c7f600763
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harlequin/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
index 6005946cc340..bc371c42c649 100644
--- a/pkgs/by-name/ha/harlequin/package.nix
+++ b/pkgs/by-name/ha/harlequin/package.nix
@@ -97,5 +97,8 @@ python3Packages.buildPythonApplication rec {
     mainProgram = "harlequin";
     maintainers = with lib.maintainers; [ pcboy ];
     platforms = lib.platforms.unix;
+    # builds but needs tree-sitter-sql at runtime
+    # "LanguageDoesNotExist: tree-sitter is available, but no built-in or user-registered language called 'sql'"
+    broken = lib.versionAtLeast python3Packages.textual.version "3.0.0";
   };
 }
