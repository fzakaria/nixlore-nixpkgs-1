From: "aabccd021" <aabccd021@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/i18n.inputMethod.ibus: fix panel option type
Date: Mon, 17 Mar 2025 04:55:45 +0000
Message-ID: <390572.patch.41d96eebe394@nixpkgs.nixlore.dev>
In-Reply-To: <390572@nixpkgs.nixlore.dev>
References: <390572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390572/commits/41d96eebe394c9d71ee41d8531ea665abe14516b
X-GitHub-Login: aabccd021
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable setting 'disable' as panel type for ibus-daemon command.

From 'ibus-daemon --help':
'-p, --panel=cmdline specify the cmdline of panel program. pass 'disable' not to start a panel program.'
---
 nixos/modules/i18n/input-method/ibus.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/i18n/input-method/ibus.nix b/nixos/modules/i18n/input-method/ibus.nix
index 7665b83e0f95..6f74c60ade13 100644
--- a/nixos/modules/i18n/input-method/ibus.nix
+++ b/nixos/modules/i18n/input-method/ibus.nix
@@ -43,7 +43,7 @@ in
           in "Enabled IBus engines. Available engines are: ${engines}.";
       };
       panel = lib.mkOption {
-        type = with lib.types; nullOr path;
+        type = with lib.types; nullOr (oneOf [ path str ]);
         default = null;
         example = lib.literalExpression ''"''${pkgs.plasma5Packages.plasma-desktop}/libexec/kimpanel-ibus-panel"'';
         description = "Replace the IBus panel with another panel.";
