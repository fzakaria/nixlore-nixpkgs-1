From: "volfyd" <volfyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama 0.1.31 -> 0.1.33
Date: Tue, 14 May 2024 20:55:01 +0000
Message-ID: <309330.c2111123422@nixpkgs.nixlore.dev>
In-Reply-To: <309330@nixpkgs.nixlore.dev>
References: <309330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309330#issuecomment-2111123422
X-GitHub-Login: volfyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made an override. It's really messy because overriding Go builds is really messy.

```
_: super: {
  ollama = let
    version = "0.1.37";
    hash = "sha256-ZorOrIOWjXltxqOXNkFJ9190EXTAn+YcjZZhDBJsLqc=";
    vendorHash = "sha256-zOQGhNcGNlQppTqZdPfx+y4fUrxH0NOUl38FN8J6ffE=";
    src = super.fetchFromGitHub {
      owner = "jmorganca";
      repo = "ollama";
      rev = "v${version}";
      inherit hash;
      fetchSubmodules = true;
    };
  in
    (super.ollama.overrideAttrs (old: rec {
      inherit version src;
      patches = let
        preparePatch = patch: hash:
          super.fetchpatch {
            url = "file://${src}/llm/patches/${patch}";
            inherit hash;
            stripLen = 1;
            extraPrefix = "llm/llama.cpp/";
          };
      in
        [(builtins.head old.patches)]
        ++ [
          (preparePatch "02-clip-log.diff" "sha256-rMWbl3QgrPlhisTeHwD7EnGRJyOhLB4UeS7rqa0tdXM=")
          (preparePatch "03-load_exception.diff" "sha256-1DfNahFYYxqlx4E4pwMKQpL+XR0bibYnDFGt6dCL4TM=")
          (preparePatch "04-metal.diff" "sha256-Ne8J9R8NndUosSK0qoMvFfKNwqV5xhhce1nSoYrZo7Y=")
          (preparePatch "05-clip-fix.diff" "sha256-rCc3xNuJR11OkyiXuau8y46hb+KYk40ZqH1Llq+lqWc=")
        ];

      postPatch = ''
        # replace inaccurate version number with actual release version
        substituteInPlace version/version.go --replace-fail 0.0.0 '${version}'
        substituteInPlace llm/generate/gen_linux.sh --replace-fail 'exit 1' ""
      '';
    }))
    .override {
      buildGo122Module = args:
        super.buildGo122Module (args
          // {
            inherit version src vendorHash;
            postFixup = let
              runtimeLibs = [
                super.rocmPackages.clr
                super.rocmPackages.hipblas
                super.rocmPackages.rocblas
                super.rocmPackages.rocsolver
                super.rocmPackages.rocsparse
                super.rocmPackages.rocm-device-libs
                (super.linkFarm
                  "rocm-clang"
                  {
                    llvm = super.rocmPackages.llvm.clang;
                  })
                super.rocmPackages.rocm-smi
              ];
              rocmPath = super.buildEnv {
                name = "rocm-path";
                paths = runtimeLibs;
              };
            in ''
              # the app doesn't appear functional at the moment, so hide it
              mv "$out/bin/app" "$out/bin/.ollama-app"
              # expose runtime libraries necessary to use the gpu
              mv "$out/bin/ollama" "$out/bin/.ollama-unwrapped"
              makeWrapper "$out/bin/.ollama-unwrapped" "$out/bin/ollama" --set-default HIP_PATH '${rocmPath}' \
                --suffix LD_LIBRARY_PATH : '/run/opengl-driver/lib:${super.lib.makeLibraryPath runtimeLibs}'
            '';
          });
    };
};
```
