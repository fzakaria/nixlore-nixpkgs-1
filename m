From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: remove dependency on`linuxPackages.nvidia_x11`, use `autoAddDriverRunpath` instead
Date: Mon, 01 Jul 2024 01:39:18 +0000
Message-ID: <323249.rc1660362899@nixpkgs.nixlore.dev>
In-Reply-To: <323249.rc1659792351@nixpkgs.nixlore.dev>
References: <323249@nixpkgs.nixlore.dev> <323249.rc1659792351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323249#discussion_r1660362899
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -118,16 +118,12 @@ let
> [...]
> -    rocmPath
> -  ] ++ lib.optionals enableCuda [
> -    linuxPackages.nvidia_x11
> -  ];
> -  wrapperOptions = builtins.concatStringsSep " " ([
> -    "--suffix LD_LIBRARY_PATH : '/run/opengl-driver/lib:${lib.makeLibraryPath runtimeLibs}'"
> +  wrapperOptions = [
> +    "--suffix LD_LIBRARY_PATH : '/run/opengl-driver/lib'"

> Maybe they're not really generated on the fly

No, they're not. They are compiled and compressed by `go generate` from ollama's custom c++ code which wraps llama-cpp's code/api, then they're embedded into the ollama binary. Ollama merely extracts them and runs them.

Ollama implements its gpu support by building multiple of these binaries, for example one that supports cuda, another that supports rocm, another that supports cpus that support simd instructions, and another fallback cpu build that is expected to work on almost all x86 cpus. At runtime, it tries running the binaries with gpu support, and if they fail it falls back to the binaries with cpu support.

This is what makes using the version of llama-cpp packaged in nix so difficult. Ollama has significant amounts of custom code that would need to be patched/spliced into llama-cpp's source, and it might require some modification to make it work right in a different environment (if ollama's custom files have to be moved, paths that refer to them would have to be updated, etc). Ollama also maintains patches for llama-cpp that are specific to particular versions of llama-cpp, so any update of llama-cpp's source would require those patches to be inspected, maybe removed or updated, which is one reason why ollama doesn't use the latest version of llama-cpp.

This applies to #323672: "reus[ing] the prebuilt llama-cpp from Nixpkgs" isn't really possible because ollama doen't use stock llama-cpp in the first place. However, I do think separating the `go generate` step into a separate derivation is still a good idea, and shouldn't be too difficult.

All of this is why I still haven't tried to replace the vendored llama-cpp with nix's llama-cpp package: it's been too intimidating, and seemed to require far more effort than I wanted to put in, especially when ollama works fine without doing so. In the long term, it might make sense to integrate into nix's llama-cpp package, but I would expect significant changes to the llama-cpp package to be required, and using the same version of llama-cpp's source as ollama expects will probably always be necessary.

> Maybe we could patchelf them during the build if we did it early enough

I think the script run by `go generate` would have to be patched to achieve that, though I'm not sure where exactly in the script that would have to go.

If I can find the right place, what would I have to put there? Should I just use patchelf to add `libcuda.so` to the binary's runpath, or is there some way to use whatever autoAddDriverRunpath does on arbitrary binaries?

> Btw I'd be grateful if you could help me wrap this into a proper test

I can't see anything obviously wrong at the moment; I'll look closer when I get the chance.

I never realized that gpu support was possible in the nixos test vms. Good to see that it actually is, though I wonder how that interacts with local test execution. If the local machine doesn't support cuda, do the tests that require cuda simply not run?
