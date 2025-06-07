From: "Nafanya" <Nafanya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llama-cpp (with vulkanSupport = true)
Date: Sat, 07 Jun 2025 11:52:45 +0000
Message-ID: <409284.c2952396401@nixpkgs.nixlore.dev>
In-Reply-To: <409284@nixpkgs.nixlore.dev>
References: <409284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409284#issuecomment-2952396401
X-GitHub-Login: Nafanya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this overlay I'm able to build and run llama.cpp

```
        (final: prev: {
          llama-cpp = prev.llama-cpp.overrideAttrs (oldAttrs: {
            postPatch =
              (oldAttrs.postPatch or "")
              + ''
                echo "Applying patch to ggml/src/ggml-vulkan/CMakeLists.txt"
                sed -i '/DCMAKE_RUNTIME_OUTPUT_DIRECTORY/d' ggml/src/ggml-vulkan/CMakeLists.txt
              '';
          });
        })
```
