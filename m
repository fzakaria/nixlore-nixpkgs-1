From: "MDM23" <MDM23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_Surrealist_2.1.6_=E2=86=92_3.0.8?=
Date: Sat, 16 Nov 2024 14:32:23 +0000
Message-ID: <356316.c2480597297@nixpkgs.nixlore.dev>
In-Reply-To: <356316@nixpkgs.nixlore.dev>
References: <356316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356316#issuecomment-2480597297
X-GitHub-Login: MDM23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@damccull As far as I can see, the update should be straightforward (I already tried it out locally - see the patch below).

However, currently the build of the cargo vendor files runs into an error. Did not find the time yet to investigate this further:

```log
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/vdyl9jhaaprpplakjp7255vgsmpbwz38-source
source root is src-tauri
chmod: cannot access 'src-tauri': No such file or directory
```

```patch
diff --git a/pkgs/by-name/su/surrealist/package.nix b/pkgs/by-name/su/surrealist/package.nix
index 82d872ea1f7b..a94d6399e0df 100644
--- a/pkgs/by-name/su/surrealist/package.nix
+++ b/pkgs/by-name/su/surrealist/package.nix
@@ -57,13 +57,13 @@ let
 
 in stdenv.mkDerivation (finalAttrs: {
   pname = "surrealist";
-  version = "2.1.6";
+  version = "3.0.8";
 
   src = fetchFromGitHub {
     owner = "surrealdb";
     repo = "surrealist";
     rev = "surrealist-v${finalAttrs.version}";
-    hash = "sha256-jOjOdrVOcGPenFW5mkkXKA64C6c+/f9KzlvtUmw6vXc=";
+    hash = "sha256-46CXldjhWc7H6wdKfMK2IlmBqfe0QHi/J1uFhbV42HY=";
   };
 
   # HACK: A dependency (surrealist -> tauri -> **reqwest**) contains hyper-tls
@@ -80,12 +80,12 @@ in stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) patches src;
     sourceRoot = finalAttrs.cargoRoot;
     name = "${finalAttrs.pname}-${finalAttrs.version}";
-    hash = "sha256-LtQS0kH+2P4odV7BJYiH6T51+iZHAM9W9mV96rNfNWs=";
+    hash = "sha256-azgDA5FFx+J53jb9dXZWnF4E1Bm9Qfp3Zz1Wrs7Z9QE=";
   };
 
   pnpmDeps = pnpm.fetchDeps {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-Y14wBYiAsctMf4Ljt7G/twGEQP2nCSDQZVG8otImnIE=";
+    hash = "sha256-U14wBYiAsctMf4Ljt7G/twGEQP2nCSDQZVG8otImnIE=";
   };
 
   nativeBuildInputs = [

```
