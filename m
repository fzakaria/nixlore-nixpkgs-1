From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bento: init at 1.4.1
Date: Wed, 29 Jan 2025 14:43:21 +0000
Message-ID: <376799.rc1934020044@nixpkgs.nixlore.dev>
In-Reply-To: <376799.rc1929617823@nixpkgs.nixlore.dev>
References: <376799@nixpkgs.nixlore.dev> <376799.rc1929617823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376799#discussion_r1934020044
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bento/package.nix b/pkgs/by-name/be/bento/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  passthru.tests.version = testers.testVersion {
> +    package = bento;
> +    command = "bento --version";
> +    version = ''
> +      Version:
> +      Date:
> +    '';
> +  };

Interesting, on which system are you building this package? And could you provide the logs of the failing build? For me the build succeeds on `x86_64-linux` with the following patch:

```patch
diff --git a/pkgs/by-name/be/bento/package.nix b/pkgs/by-name/be/bento/package.nix
index 2bc271191353..a9d66ea46fbb 100644
--- a/pkgs/by-name/be/bento/package.nix
+++ b/pkgs/by-name/be/bento/package.nix
@@ -3,9 +3,8 @@
   fetchFromGitHub,
   buildGoModule,
   stdenv,
+  versionCheckHook,
   nix-update-script,
-  testers,
-  bento,
 }:
 
 buildGoModule rec {
@@ -26,16 +25,16 @@ buildGoModule rec {
     "cmd/serverless/bento-lambda"
   ];
 
-  doInstallCheck = true;
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/warpstreamlabs/bento/internal/cli.Version=${version}"
+    "-X main.Version=${version}"
+  ];
 
-  passthru.tests.version = testers.testVersion {
-    package = bento;
-    command = "bento --version";
-    version = ''
-      Version:
-      Date:
-    '';
-  };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
 
   passthru.updateScript = nix-update-script { };
 
```
