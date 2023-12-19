From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Tue, 19 Dec 2023 15:33:58 +0000
Message-ID: <269551.c1862992356@nixpkgs.nixlore.dev>
In-Reply-To: <269551@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#issuecomment-1862992356
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: I started getting eval errors and bisected it to this commit:
```
$ nix flake check
• Updated input 'nixpkgs':
    'github:NixOS/nixpkgs/29653f452eb7c6728d8c6600b7d27d6f483ca791' (2023-12-13)
  → 'github:NixOS/nixpkgs/bef10a5ace31b021e938fced8e6b86cf293e4010' (2023-12-13)
error:
       … while checking flake output 'hydraJobs'

         at «none»:0: (source not available)

       … while calling the 'head' builtin

         at /nix/store/qav9x9cyw9d3xc2bdwb7ghg20hvcwfkq-source/lib/attrsets.nix:960:11:

          959|         || pred here (elemAt values 1) (head values) then
          960|           head values
             |           ^
          961|         else

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'i686-linux' missing

       at /nix/store/a5spqvgdp4qxhz4arxxn2374jv0r7acv-source/modules/transposition.nix:70:32:

           69|       mapAttrs
           70|         (attrName: attrConfig: flake.${attrName}.${system})
             |                                ^
           71|         config.transposition;
```
