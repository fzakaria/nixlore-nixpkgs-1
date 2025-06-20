From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vectorcode.chromadb: enable check phase
Date: Fri, 20 Jun 2025 09:56:20 +0000
Message-ID: <417811.c2990611603@nixpkgs.nixlore.dev>
In-Reply-To: <417811@nixpkgs.nixlore.dev>
References: <417811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417811#issuecomment-2990611603
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see.

The base chromadb package has: https://github.com/NixOS/nixpkgs/blob/c42d484a470999f8bcfd322d34168efd3ad5f2f4/pkgs/development/python-modules/chromadb/default.nix#L172-L174

However IIUC that actually means the package _is_ broken on ARM linux, it is just hiding it by skipping the import check.  
_(EDIT3: after reading https://github.com/NixOS/nixpkgs/pull/412528#discussion_r2129396116, it sounds like it is only broken when running in the sandbox, so it should work at runtime)_

If so, we should do:

```diff
diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
index 868cd5a7ca42..704df33ccd31 100644
--- a/pkgs/development/python-modules/chromadb/default.nix
+++ b/pkgs/development/python-modules/chromadb/default.nix
@@ -169,9 +169,7 @@ buildPythonPackage rec {
     starlette
   ];
 
-  # Disable on aarch64-linux due to broken onnxruntime
-  # https://github.com/microsoft/onnxruntime/issues/10038
-  pythonImportsCheck = lib.optionals (stdenv.hostPlatform.system != "aarch64-linux") [ "chromadb" ];
+  pythonImportsCheck = [ "chromadb" ];
 
   # Test collection breaks on aarch64-linux
   doCheck = stdenv.hostPlatform.system != "aarch64-linux";
@@ -271,5 +269,8 @@ buildPythonPackage rec {
       sarahec
     ];
     mainProgram = "chroma";
+    # Broken on aarch64-linux due to onnxruntime issue:
+    # https://github.com/microsoft/onnxruntime/issues/10038
+    broken = with stdenv.hostPlatform; isAarch && isLinux;
   };
 }
```

#### EDIT:

It looks like the onnxruntime may also be masking issues, as it will _usually_ have it's check phase disabled on aarch64-linux: https://github.com/NixOS/nixpkgs/blob/08f22084e6085d19bcfb4be30d1ca76ecb96fe54/pkgs/by-name/on/onnxruntime/package.nix#L240-L241

I suspect it should also be marked broken on aarch64-linux, but I don't want this PR's scope to grow too much.

cc onnxruntime maintainers: @puffnfresh @ck3d @cbourjau

#### EDIT2:

Some prior discussion on this in https://github.com/NixOS/nixpkgs/pull/412528#discussion_r2129396116
