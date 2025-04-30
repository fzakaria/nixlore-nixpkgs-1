From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speedscope: init at 1.22.2
Date: Wed, 30 Apr 2025 15:13:55 +0000
Message-ID: <402996.r2807443934@nixpkgs.nixlore.dev>
In-Reply-To: <402996@nixpkgs.nixlore.dev>
References: <402996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402996#pullrequestreview-2807443934
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works 👍 
![image](https://github.com/user-attachments/assets/2649e53e-ce69-420d-b4a6-d76d2e5e36ef)

Since there aren't any tests, adding a the version check hook as a smoke-test would be a good idea I think. Something like:
```patch
diff --git a/pkgs/by-name/sp/speedscope/package.nix b/pkgs/by-name/sp/speedscope/package.nix
index 54e36294a34c..eef2bb0e8cc0 100644
--- a/pkgs/by-name/sp/speedscope/package.nix
+++ b/pkgs/by-name/sp/speedscope/package.nix
@@ -3,6 +3,7 @@
   buildNpmPackage,
   fetchFromGitHub,
   git,
+  versionCheckHook,
 }:
 
 buildNpmPackage rec {
@@ -47,6 +48,11 @@ buildNpmPackage rec {
     rm lib/node_modules/speedscope/node_modules/.bin/sshpk*
   '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
   meta = {
     description = "A fast, interactive web-based viewer for performance profiles";
     homepage = "https://github.com/jlfwong/speedscope";
```

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>
