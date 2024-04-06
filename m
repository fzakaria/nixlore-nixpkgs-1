From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] local-ai: inherit cudaSupport from config
Date: Sat, 06 Apr 2024 06:27:16 +0000
Message-ID: <301780.c2040989796@nixpkgs.nixlore.dev>
In-Reply-To: <301780@nixpkgs.nixlore.dev>
References: <301780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301780#issuecomment-2040989796
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * can I move the tests to their own file pkgs/by-name/lo/local-ai/tests.nix as I find them distracting in the main package ?

yes, good idea

> * why do we redefine gpt4all instead of overriding its source ?

no, gpt4all builds a full gpt4all with a lot of dependencies. This derivation only builds the go-lang bindings, which needs supprisingly no dependencies? It could be broken?

> * when trying to hack on local-ai codebase, it tries to fetch the backends either `make prepare` or `make build` fail because they try to build the backends passthru.local-packages. Do you do a `GRPC_BACKENDS=path-to-local-ai.passthru.local-packages make prepare` when (and if) you hack on the localai codebase ? I tried a `nix develop ~/nixpkgs#local-ai` but local-ai still tried to build backends so I think we might be able to export GRPC_BACKENDS and have a smoother dev experience

You should be able to build local-ai in a development shell with following steps:

```sh
nix develop .#local-ai
unpackPhase
cd source
patchPhase
eval "$buildPhase"
```
