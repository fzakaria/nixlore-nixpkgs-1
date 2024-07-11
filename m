From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] local-ai: 2.17.1 -> 2.18.1
Date: Thu, 11 Jul 2024 09:31:13 +0000
Message-ID: <324987.c2222464994@nixpkgs.nixlore.dev>
In-Reply-To: <324987@nixpkgs.nixlore.dev>
References: <324987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324987#issuecomment-2222464994
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

might be an issue with cuda: I have:
```

           > # github.com/mudler/LocalAI/backend/go/llm/bert
           > /nix/store/3v17dij8rvg7q99009swxg52995r7s22-go-1.22.5/share/go/pkg/tool/linux_amd64/link: running g++ failed: exit status 1
           > /nix/store/2p1sq1nr09xr3xb1a9lrjgdanvk1aakb-binutils-2.42/bin/ld: cannot find -lcudart: No such file or directory
           > /nix/store/2p1sq1nr09xr3xb1a9lrjgdanvk1aakb-binutils-2.42/bin/ld: cannot find -lcudart: No such file or directory
           > /nix/store/2p1sq1nr09xr3xb1a9lrjgdanvk1aakb-binutils-2.42/bin/ld: cannot find -lcudart: No such file or directory
           > /nix/store/2p1sq1nr09xr3xb1a9lrjgdanvk1aakb-binutils-2.42/bin/ld: cannot find -lcudart: No such file or directory
           > collect2: error: ld returned 1 exit status
           >
           > make: *** [Makefile:663: backend-assets/grpc/bert-embeddings] Error 1
           For full logs, run 'nix log /nix/store/3z4ap2b1c0vfj19q0mnyli1gjahpdgg8-local-ai-2.18.1.drv'.
    error: 1 dependencies of derivation '/nix/store/bf29i8vs7bzh4avdlq76qgm4fks5cp9g-home-manager-path.drv' failed to build
    error: 1 dependencies of derivation '/nix/store/611hypg31wmgi71vd5nlv40157zywr5w-home-manager-generation.drv' failed to build
    error: 1 dependencies of derivation '/nix/store/l9nfxbyg7l320b0rgcjy38q1vqg9dac4-user-environment.drv' failed to build
    ```
    
    I tried to add cudart to bert's propagatedbuildinputs but it might need a more precise makeFlag
