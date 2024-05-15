From: "volfyd" <volfyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama 0.1.31 -> 0.1.33
Date: Wed, 15 May 2024 15:59:02 +0000
Message-ID: <309330.c2112926195@nixpkgs.nixlore.dev>
In-Reply-To: <309330@nixpkgs.nixlore.dev>
References: <309330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309330#issuecomment-2112926195
X-GitHub-Login: volfyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your nixpkgs works for me if I use the HSA_OVERRIDE_GFX_VERSION="11.0.0" environment variable. (I omited some output):
```
$ mkdir ~/..code/abysssol
$ cd ~/..code/abysssol
$ git clone --reference ~/..code/nixpkgs https://github.com/abysssol/nixpkgs.git
$ cd nixpkgs
$ git checkout ollama-update-0.1.37                                             
$ sed -i -e 's/acceleration ? null/acceleration ? "rocm"/' pkgs/tools/misc/ollama/default.nix 
$ nix build .#ollama
$ sudo systemctl stop ollama                                                                  
$ result/bin/ollama serve
...
time=2024-05-15T10:21:12.215-04:00 level=INFO source=amd_linux.go:311 msg="no compatible amdgpu devices detected"
^C
$ HSA_OVERRIDE_GFX_VERSION="11.0.0" result/bin/ollama serve
...
time=2024-05-15T10:21:48.861-04:00 level=INFO source=amd_linux.go:304 msg="skipping rocm gfx compatibility check" HSA_OVERRIDE_GFX_VERSION=11.0.0
time=2024-05-15T10:21:48.861-04:00 level=INFO source=types.go:71 msg="inference compute" id=0 library=rocm compute=gfx1100 driver=0.0 name=1002:744c total="20.0 GiB" available="20.0 GiB"
^C
```

So then I got curious, and I removed the change I proposed (add the libraries as runtime dependencies). Note that the diff is relative to your commit, so it is showing me removing the runtime deps.

```
$ vi pkgs/tools/misc/ollama/default.nix
$ git diff
diff --git a/pkgs/tools/misc/ollama/default.nix b/pkgs/tools/misc/ollama/default.nix
index dbe46f2fc4c6..69fe04da371c 100644
--- a/pkgs/tools/misc/ollama/default.nix
+++ b/pkgs/tools/misc/ollama/default.nix
@@ -24,7 +24,7 @@
 
 , config
   # one of `[ null false "rocm" "cuda" ]`
-, acceleration ? null
+, acceleration ? "rocm"
 }:
 
 let
@@ -107,9 +107,9 @@ let
   };
 
   runtimeLibs = lib.optionals enableRocm
-    (rocmLibs ++ [
+    [
       rocmPackages.rocm-smi
-    ])
+    ]
   ++ lib.optionals enableCuda [
     linuxPackages.nvidia_x11
   ];
$ nix build .#ollama
$ HSA_OVERRIDE_GFX_VERSION="11.0.0" result/bin/ollama serve
...
time=2024-05-15T10:47:09.055-04:00 level=INFO source=types.go:71 msg="inference compute" id=0 library=rocm compute=gfx1100 driver=0.0 name=1002:744c total="20.0 GiB" available="20.0 GiB"
^C
```
And that still worked! So my theory may be incorrect. I don't know why this is working on my system and not yours. Perhaps I have something different in my NixOS config? I will try again, reverting even more of the change...
