From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2025-01-25 -> nightly-2025-03-28
Date: Wed, 19 Mar 2025 20:41:39 +0000
Message-ID: <384323.c2738057777@nixpkgs.nixlore.dev>
In-Reply-To: <384323@nixpkgs.nixlore.dev>
References: <384323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384323#issuecomment-2738057777
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also @liberodark please rebase your PR on the current revision of the master branch as well as apply this hash update so we can confirm that everything will build properly before we merge into master. Once you do this and confirm with `nixpkgs-review` then we should be in the clear again.

```diff
diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
index fbafea24517d..a2d9be7f8709 100644
--- a/pkgs/by-name/ru/ruffle/package.nix
+++ b/pkgs/by-name/ru/ruffle/package.nix
@@ -23,17 +23,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ruffle";
-  version = "0-nightly-2025-03-16";
+  version = "0-nightly-2025-03-18";
 
   src = fetchFromGitHub {
     owner = "ruffle-rs";
     repo = "ruffle";
     tag = lib.strings.removePrefix "0-" finalAttrs.version;
-    hash = "sha256-gJx3rUnSEBNWM8/sxd2vSUNMb6Yop5KeYksJvLeUg+s=";
+    hash = "sha256-d2G1iFips16ZCihvApYvS9/cuDuV7mpVVq6Mh0L6HeY=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-Cg5oZ7fRULlSgn879dBfRkQIyBSjROkM0RAMTEpoMlc=";
+  cargoHash = "sha256-uf9WIx5BEyDyn9Dk3f5zIF8d12gZUAXrxELGuz7cOb4=";
   cargoBuildFlags = lib.optional withRuffleTools "--workspace";
 
   env =
```
