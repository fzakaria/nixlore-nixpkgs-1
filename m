From: "AdrienLemaire" <AdrienLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vectorcode: fails to start bundled chromadb
Date: Wed, 18 Jun 2025 12:46:14 +0000
Message-ID: <415770.c2984055836@nixpkgs.nixlore.dev>
In-Reply-To: <415770@nixpkgs.nixlore.dev>
References: <415770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415770#issuecomment-2984055836
X-GitHub-Login: AdrienLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After running `nix flake update`, I'm now getting this error on `nixos-rebuild`
```
error: builder for '/nix/store/591i8lhlrb3wrjz3vjsbwm2fz4ax7dpx-vectorcode-0.6.10.drv' failed with exit code 1;
       last 25 log lines:
       >  - Adding src/vectorcode/mcp_main.py -> vectorcode/mcp_main.py
       >  - Adding src/vectorcode/subcommands/__init__.py -> vectorcode/subcommands/__init__.py
       >  - Adding src/vectorcode/subcommands/check.py -> vectorcode/subcommands/check.py
       >  - Adding src/vectorcode/subcommands/chunks.py -> vectorcode/subcommands/chunks.py
       >  - Adding src/vectorcode/subcommands/clean.py -> vectorcode/subcommands/clean.py
       >  - Adding src/vectorcode/subcommands/drop.py -> vectorcode/subcommands/drop.py
       >  - Adding src/vectorcode/subcommands/hooks.py -> vectorcode/subcommands/hooks.py
       >  - Adding src/vectorcode/subcommands/init.py -> vectorcode/subcommands/init.py
       >  - Adding src/vectorcode/subcommands/ls.py -> vectorcode/subcommands/ls.py
       >  - Adding src/vectorcode/subcommands/prompt.py -> vectorcode/subcommands/prompt.py
       >  - Adding src/vectorcode/subcommands/query/__init__.py -> vectorcode/subcommands/query/__init__.py
       >  - Adding src/vectorcode/subcommands/query/reranker/__init__.py -> vectorcode/subcommands/query/reranker/__init__.py
       >  - Adding src/vectorcode/subcommands/query/reranker/base.py -> vectorcode/subcommands/query/reranker/base.py
       >  - Adding src/vectorcode/subcommands/query/reranker/cross_encoder.py -> vectorcode/subcommands/query/reranker/cross_encoder.py
       >  - Adding src/vectorcode/subcommands/query/reranker/naive.py -> vectorcode/subcommands/query/reranker/naive.py
       >  - Adding src/vectorcode/subcommands/update.py -> vectorcode/subcommands/update.py
       >  - Adding src/vectorcode/subcommands/vectorise.py -> vectorcode/subcommands/vectorise.py
       >  - Adding vectorcode-0.6.10.dist-info/RECORD -> vectorcode-0.6.10.dist-info/RECORD
       > Successfully built vectorcode-0.6.10-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for vectorcode-0.6.10-py3-none-any.whl
       >   - chromadb<=0.6.3 not satisfied by version 1.0.12
       For full logs, run:
         nix log /nix/store/591i8lhlrb3wrjz3vjsbwm2fz4ax7dpx-vectorcode-0.6.10.drv
error: 1 dependencies of derivation '/nix/store/w41iwqq68k1jp2g4hjrdnwpdbbliz2q7-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sy2qd5yqb7h8k8lb1yq2pkdcwk8m5hkm-nixos-system-xps13-9320-25.11.20250617.c539ae8.drv' failed to build
Command '['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', 'git+file:///home/dori/Projects/Perso/hydenix#nixosConfigurations."xps13-9320".config.system.build.toplevel', '--no-link']' returned non-zero exit status 1.
```
>  chromadb<=0.6.3 not satisfied by version 1.0.12

Looks like it's been mentioned in https://github.com/NixOS/nixpkgs/pull/416834#discussion_r2153541359  , wait and see

🤷
