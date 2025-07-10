From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [25.05] nushellPlugins.*: refactor, add checks, mark some as broken
Date: Thu, 10 Jul 2025 01:38:30 +0000
Message-ID: <421135.c3054903861@nixpkgs.nixlore.dev>
In-Reply-To: <421135@nixpkgs.nixlore.dev>
References: <421135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421135#issuecomment-3054903861
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the current version (8aae88f5984848f6ecfa210d80c308d828ba23ab) is missing 8f7a6eca02c63f7e5e0693f464857b0a8a2a83ad and 7c48977c0c139bd16121cb882861f31ebc73180d? 

---
Command run: `git diff 39b9d2b262ec5af9cd11c23fcba27b05864f707b..8aae88f5984848f6ecfa210d80c308d828ba23ab -- pkgs/shells/nushell`

```diff
diff --git a/pkgs/shells/nushell/plugins/dbus.nix b/pkgs/shells/nushell/plugins/dbus.nix
index 6d322641b541..8b37fad33a8e 100644
--- a/pkgs/shells/nushell/plugins/dbus.nix
+++ b/pkgs/shells/nushell/plugins/dbus.nix
@@ -33,8 +33,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ aftix ];
     platforms = lib.platforms.linux;
-    # "Plugin `dbus` is compiled for nushell version 0.101.0, which is not
-    # compatible with version 0.104.0"
-    broken = true;
   };
 })
diff --git a/pkgs/shells/nushell/plugins/net.nix b/pkgs/shells/nushell/plugins/net.nix
index 900b53e7a0df..17994aaaa15d 100644
--- a/pkgs/shells/nushell/plugins/net.nix
+++ b/pkgs/shells/nushell/plugins/net.nix
@@ -1,36 +1,36 @@
 {
-  stdenv,
   lib,
   rustPlatform,
   fetchFromGitHub,
   nix-update-script,
 }:

-rustPlatform.buildRustPackage (finalAttrs: {
+rustPlatform.buildRustPackage rec {
   pname = "nu_plugin_net";
   version = "1.10.0";

   src = fetchFromGitHub {
     owner = "fennewald";
     repo = "nu_plugin_net";
-    tag = "${finalAttrs.version}";
+    rev = "refs/tags/${version}";
     hash = "sha256-HiNydU40FprxVmRRZtnXom2kFYI04mbeuGTq8+BMh7o=";
   };

+  useFetchCargoVendor = true;
   cargoHash = "sha256-tq0XqY2B7tC2ep8vH6T3nkAqxqhniqzYnhbkfB3SbHU=";

-  nativeBuildInputs = lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
+  nativeBuildInputs = [ rustPlatform.bindgenHook ];

   # there are no tests
   doCheck = false;

   passthru.updateScript = nix-update-script { };

-  meta = {
+  meta = with lib; {
     description = "Nushell plugin to list system network interfaces";
     homepage = "https://github.com/fennewald/nu_plugin_net";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ happysalada ];
+    license = licenses.mit;
+    maintainers = with maintainers; [ happysalada ];
     mainProgram = "nu_plugin_net";
   };
-})
+}
```
