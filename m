From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.chromadb: fixes
Date: Thu, 05 Jun 2025 17:10:36 +0000
Message-ID: <412528.rc2129396116@nixpkgs.nixlore.dev>
In-Reply-To: <412528.rc2128394404@nixpkgs.nixlore.dev>
References: <412528@nixpkgs.nixlore.dev> <412528.rc2128394404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412528#discussion_r2129396116
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chromadb/0.nix b/pkgs/development/python-modules/chromadb/0.nix
> @@ -0,0 +1,211 @@
> [...]
> +    homepage = "https://github.com/chroma-core/chroma";
> +    changelog = "https://github.com/chroma-core/chroma/releases/tag/${version}";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [
> +      fab
> +      sarahec
> +    ];
> +    mainProgram = "chroma";

TL;dr the app is fine on aarch64-linux (tests pass), but the dependencies check breaks when sandboxed (same platform).

The error logs say
```sh
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: chromadb
Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible
Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
Error in cpuinfo: failed to parse both lists of possible and present processors
terminate called after throwing an instance of 'onnxruntime::OnnxRuntimeException'
```

https://github.com/microsoft/onnxruntime/issues/10038 documents the failure. When `cpuinfo` runs, it looks for `/sys/devices/system/cpu/{possible,present}`. If these can't be read (in the sandbox, for example) `cpuinfo` returns "true" for x86 and throws an exception for arm. (see https://github.com/microsoft/onnxruntime/issues/10038#issuecomment-2326649214, https://github.com/NixOS/nixpkgs/pull/409264#discussion_r2101465986, and https://github.com/cmm/nixpkgs/commit/6747e4eacb413975e9e1249a271c43df070685b6)

My fix: disable `pythonImportsCheck` on `aarch64-linux` only.
