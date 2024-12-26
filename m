From: "mastoca" <mastoca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.1 -> 0.5.4
Date: Thu, 26 Dec 2024 15:50:19 +0000
Message-ID: <365718.rc1897991792@nixpkgs.nixlore.dev>
In-Reply-To: <365718.rc1897844426@nixpkgs.nixlore.dev>
References: <365718@nixpkgs.nixlore.dev> <365718.rc1897844426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365718#discussion_r1897991792
X-GitHub-Login: mastoca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -169,14 +169,10 @@ goBuild {
>      ++ lib.optionals enableCuda cudaLibs
>      ++ lib.optionals stdenv.hostPlatform.isDarwin metalFrameworks;
>  
> -  patches = [
> -    # ollama's build script is unable to find hipcc
> -    ./rocm.patch
> -  ];
> -

upstream reorganized the make files 

```
$ cat make/rocm-defs.make

# Common definitions for the various Makefiles which set cuda settings
# No rules are defined here so this is safe to include at the beginning of other makefiles

ifeq ($(OS),windows)
	HIP_COMPILER:=$(wildcard $(HIP_PATH)/bin/hipcc.bin.exe)
else ifeq ($(OS),linux)
	HIP_PATH?=$(shell ls -d /opt/rocm 2>/dev/null)
	HIP_COMPILER:=$(wildcard $(HIP_PATH)/bin/hipcc)
endif
```

I'm not sure if we need to make a new patch yet as I got another error
