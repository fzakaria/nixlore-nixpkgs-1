From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pidginPackages: move __attrsFailEvaluation to allow deeper evaluation
Date: Mon, 01 Jul 2024 18:24:52 +0000
Message-ID: <323867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323867
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

The test (`nix-build pkgs/test/release/default.nix`) test continues to pass.

These lines were added in https://github.com/NixOS/nixpkgs/pull/269356.

New derivations reported:

```diff
--- /dev/fd/63	2024-07-04 10:21:33.667962671 -0700
+++ /dev/fd/62	2024-07-04 10:21:33.667962671 -0700
@@ -51996,8 +51996,34 @@
   "pidginPackages.pidgin-sipe",
   "pidginPackages.pidgin-skypeweb",
   "pidginPackages.pidgin-window-merge",
   "pidginPackages.pidgin-xmpp-receipts",
+  "pidginPackages.pidginPackages.pidgin",
+  "pidginPackages.pidginPackages.pidgin-carbons",
+  "pidginPackages.pidginPackages.pidgin-indicator",
+  "pidginPackages.pidginPackages.pidgin-latex",
+  "pidginPackages.pidginPackages.pidgin-mra",
+  "pidginPackages.pidginPackages.pidgin-msn-pecan",
+  "pidginPackages.pidginPackages.pidgin-opensteamworks",
+  "pidginPackages.pidginPackages.pidgin-osd",
+  "pidginPackages.pidginPackages.pidgin-otr",
+  "pidginPackages.pidginPackages.pidgin-sipe",
+  "pidginPackages.pidginPackages.pidgin-skypeweb",
+  "pidginPackages.pidginPackages.pidgin-window-merge",
+  "pidginPackages.pidginPackages.pidgin-xmpp-receipts",
+  "pidginPackages.pidginPackages.purple-discord",
+  "pidginPackages.pidginPackages.purple-facebook",
+  "pidginPackages.pidginPackages.purple-googlechat",
+  "pidginPackages.pidginPackages.purple-hangouts",
+  "pidginPackages.pidginPackages.purple-lurch",
+  "pidginPackages.pidginPackages.purple-matrix",
+  "pidginPackages.pidginPackages.purple-mm-sms",
+  "pidginPackages.pidginPackages.purple-plugin-pack",
+  "pidginPackages.pidginPackages.purple-signald",
+  "pidginPackages.pidginPackages.purple-slack",
+  "pidginPackages.pidginPackages.purple-vk-plugin",
+  "pidginPackages.pidginPackages.purple-xmpp-http-upload",
+  "pidginPackages.pidginPackages.tdlib-purple",
   "pidginPackages.purple-discord",
   "pidginPackages.purple-facebook",
   "pidginPackages.purple-googlechat",
   "pidginPackages.purple-hangouts",
```

## Things done

- [x] Tested, as applicable:
  - [x] `nix-build pkgs/test/release/default.nix`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/323867
base-commit: 225b5d75242add18ffaf67579acb6549510ca2f7
