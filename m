From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ollama` fails to launch CUDA runner with `libcublas.so` not found
Date: Mon, 16 Sep 2024 21:53:24 +0000
Message-ID: <342385.c2354093130@nixpkgs.nixlore.dev>
In-Reply-To: <342385@nixpkgs.nixlore.dev>
References: <342385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342385#issuecomment-2354093130
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This awful hack fixes the issue for me:
```diff
diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index c1451d42faae..5f357e6035f9 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -102,7 +102,7 @@ let
       # these llama-cpp binaries are unaffected by the ollama binary's DT_RUNPATH
       # LD_LIBRARY_PATH is temporarily required to use the gpu
       # until these llama-cpp binaries can have their runpath patched
-      "--suffix LD_LIBRARY_PATH : '${addDriverRunpath.driverLink}/lib'"
+      "--suffix LD_LIBRARY_PATH : '${addDriverRunpath.driverLink}/lib:${lib.getLib cudaPackages.libcublas}/lib'"
     ]
     ++ lib.optionals enableRocm [
       "--suffix LD_LIBRARY_PATH : '${rocmPath}/lib'"
```
