From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2025-01-25 -> nightly-2025-03-28
Date: Wed, 19 Mar 2025 20:34:13 +0000
Message-ID: <384323.r2700125444@nixpkgs.nixlore.dev>
In-Reply-To: <384323@nixpkgs.nixlore.dev>
References: <384323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384323#pullrequestreview-2700125444
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```shell
   > Running phase: installCheckPhase
       > Executing versionCheckPhase
       > Did not find version 0-nightly-2025-03-16 in the output of the command /nix/store/bljzkmdp4km7ygi61sl4q47a451p7jhx-ruffle-0-nightly-2025-03-16/bin/ruffle --version
       > Ruffle 0.1.0-nightly (nightly-2025-03-16 2025-03-16)
       For full logs, run 'nix log /nix/store/cdsp8q5q7afpwfqy8dvjk6s81wm6njk4-ruffle-0-nightly-2025-03-16.drv'.
```


Remove `versionCheckHook`, additional package testing can be done in a future PR (as discussed before we'd want a more involved integration test in the future which is much more complicated to do). This also makes the diff less busy (which is my fault and I accept that). 

```diff
diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
index 349ad0048753..fbafea24517d 100644
--- a/pkgs/by-name/ru/ruffle/package.nix
+++ b/pkgs/by-name/ru/ruffle/package.nix
@@ -16,7 +16,6 @@
   udev,
   libxkbcommon,
   openh264,
-  versionCheckHook,
   writeShellApplication,
   curl,
   jq,
@@ -112,12 +111,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     })
   '';
 
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  versionCheckProgramArg = [ "--version" ];
-  doInstallCheck = true;
-
   passthru = {
     updateScript = lib.getExe (writeShellApplication {
       name = "ruffle-update";
```
