From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/i18n: Explain how to add to the default list
Date: Sun, 19 Jan 2025 15:00:35 +0000
Message-ID: <375079.patch.5d5a37bc5762@nixpkgs.nixlore.dev>
In-Reply-To: <375079@nixpkgs.nixlore.dev>
References: <375079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375079/commits/5d5a37bc5762278672e9927efced75bb4fd554a2
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without repeating the literal default expression:

```nix
i18n.supportedLocales = myLocales ++ lib.unique [omitted rest of expression]
```

And without hard-coding the current default value, which could change:

```nix
i18n.supportedLocales = myLocales ++ [
  "C.UTF-8/UTF-8"
  "en_US.UTF-8/UTF-8"
]
```
---
 nixos/modules/config/i18n.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/config/i18n.nix b/nixos/modules/config/i18n.nix
index 515805ef5b1b..648ca8419bfa 100644
--- a/nixos/modules/config/i18n.nix
+++ b/nixos/modules/config/i18n.nix
@@ -74,6 +74,18 @@
           `"all"` means that all locales supported by
           Glibc will be installed.  A full list of supported locales
           can be found at <https://sourceware.org/git/?p=glibc.git;a=blob;f=localedata/SUPPORTED>.
+
+          `i18n.defaultLocale` and `i18n.extraLocaleSettings` are added to
+          `supportedLocales` by default. To add other locales to this list
+          without repeating the default expression, use this expression:
+
+          ```nix
+          i18n.supportedLocales = options.i18n.supportedLocales.default ++ [
+            "en_US.UTF-8/UTF-8"
+            "nl_NL.UTF-8/UTF-8"
+            "nl_NL/ISO-8859-1"
+          ]
+          ```
         '';
       };
 
