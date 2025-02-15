From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bunster: init at 0.8.0
Date: Sat, 15 Feb 2025 13:25:22 +0000
Message-ID: <382239.c2660925421@nixpkgs.nixlore.dev>
In-Reply-To: <382239@nixpkgs.nixlore.dev>
References: <382239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382239#issuecomment-2660925421
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some suggestions: (including suggestions from the previous review)
```diff
diff --git a/pkgs/by-name/bu/bunster/package.nix b/pkgs/by-name/bu/bunster/package.nix
index 7048b95c19bd..5181f4c6a2f2 100644
--- a/pkgs/by-name/bu/bunster/package.nix
+++ b/pkgs/by-name/bu/bunster/package.nix
@@ -2,6 +2,8 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 buildGoModule rec {
@@ -11,16 +13,23 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "yassinebenaid";
     repo = "bunster";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-ZooaM9zi6tC7Y6Oks7OEtMPX0+4kd1UaBGzfNLgCj10=";
   };
 
   vendorHash = "sha256-Gs+8J+yEVynsBte3Hnx7jnYRPa/61CIISDbMyDKhPRE=";
-  doCheck = false;
+  doCheck = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "version";
+
+  passthru.updateScript = nix-update-script {};
 
   meta = {
-    description = "Compile shell scripts to static binaries.";
+    description = "Compile shell scripts to static binaries";
     homepage = "https://github.com/yassinebenaid/bunster";
+    changelog = "https://github.com/yassinebenaid/bunster/releases/tag/v{version}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
       yunz
```
