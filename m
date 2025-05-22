From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/i18n: Re-add special handling of LANGUAGE
Date: Thu, 22 May 2025 14:04:16 +0000
Message-ID: <409777.patch.82dfbe95f552@nixpkgs.nixlore.dev>
In-Reply-To: <409777@nixpkgs.nixlore.dev>
References: <409777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409777/commits/82dfbe95f55235c5b5df6ac5b24f6d3c822b19df
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 263297b4e5d3aa820be4b98e20e00a40e33aa4e7 while also
explaining in the docs where exactly LANGUAGE is ignored, and why.

Fixes #409306.
---
 nixos/modules/config/i18n.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/config/i18n.nix b/nixos/modules/config/i18n.nix
index 22a47d5bdffa..67b0e2a897af 100644
--- a/nixos/modules/config/i18n.nix
+++ b/nixos/modules/config/i18n.nix
@@ -12,6 +12,8 @@ let
       "${config.i18n.defaultLocale}/${config.i18n.defaultCharset}"
     ]
     ++ lib.pipe config.i18n.extraLocaleSettings [
+      # See description of extraLocaleSettings for why is this ignored here.
+      (lib.filterAttrs (n: v: n != "LANGUAGE"))
       (lib.mapAttrs (n: v: (sanitizeUTF8Capitalization v)))
       (lib.mapAttrsToList (LCRole: lang: lang + "/" + (config.i18n.localeCharsets.${LCRole} or "UTF-8")))
     ]
@@ -92,6 +94,12 @@ in
           character set, and it must not be added manually here. To use a
           non-`UTF-8` character set such as ISO-XXXX-8, the
           {option}`i18n.localeCharsets` can be used.
+
+          Note that if the [`LANGUAGE`
+          key](https://www.gnu.org/software/gettext/manual/html_node/The-LANGUAGE-variable.html)
+          is used in this option, it is ignored when computing the locales
+          required to be installed, because the possible values of this key are
+          more diverse and flexible then the others.
         '';
       };
       localeCharsets = lib.mkOption {
