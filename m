From: "Lily Ballard" <lily@ballards.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/pay-respects: fix option documentation
Date: Fri, 04 Jul 2025 03:54:52 +0000
Message-ID: <422272.patch.1f90ec3a9368@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272/commits/1f90ec3a936800112369e3ae4cf7863590a9c1ee
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `default` references a config value from another module, so it needs
`defaultText` as well.
---
 nixos/modules/programs/pay-respects.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/pay-respects.nix b/nixos/modules/programs/pay-respects.nix
index b8fc8e374936..42ae360bdb41 100644
--- a/nixos/modules/programs/pay-respects.nix
+++ b/nixos/modules/programs/pay-respects.nix
@@ -143,6 +143,7 @@ in
             };
             locale = mkOption {
               default = toLower (replaceStrings [ "_" ] [ "-" ] (substring 0 5 config.i18n.defaultLocale));
+              defaultText = literalExpression ''toLower (replaceStrings [ "_" ] [ "-" ] (substring 0 5 config.i18n.defaultLocale))'';
               example = "nl-be";
               type = str;
               description = ''
