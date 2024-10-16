From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prisma,prisma-engines: 5.18.0 -> 5.21.0
Date: Wed, 16 Oct 2024 05:56:18 +0000
Message-ID: <348844.c2415798166@nixpkgs.nixlore.dev>
In-Reply-To: <348844@nixpkgs.nixlore.dev>
References: <348844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348844#issuecomment-2415798166
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am getting `5.19.1` for `prisma --version` and wanted to make sure that it's not an issue.

@donovanglover That's your `prisma` (Prisma CLI) version. In my case it shows `5.21.0` without problem, so I wonder if you have another `prisma` in your PATH.

```
[root@nixos:~/nixpkgs]# nix build --no-link --print-out-paths -L "/root/nixpkgs/#legacyPackages.x86_64-linux.nodePackages.prisma"
/nix/store/fs1h6i0fq4497lgfbcfkvaw56751gg39-prisma-5.21.0

[root@nixos:~/nixpkgs]# /nix/store/fs1h6i0fq4497lgfbcfkvaw56751gg39-prisma-5.21.0/bin/prisma --version
prisma:warn Prisma failed to detect the libssl/openssl version to use, and may not work as expected. Defaulting to "openssl-1.1.x".
Please manually install OpenSSL and try installing Prisma again.
prisma:warn Prisma failed to detect the libssl/openssl version to use, and may not work as expected. Defaulting to "openssl-1.1.x".
Please manually install OpenSSL and try installing Prisma again.
prisma                  : 5.21.0
@prisma/client          : Not found
Computed binaryTarget   : linux-nixos
Operating System        : linux
Architecture            : x64
Node.js                 : v20.17.0
Query Engine (Node-API) : libquery-engine 0000000000000000000000000000000000000000 (at ../../nix/store/6clyqkisnl9a142d3blx6mxp1mhxwcnm-prisma-engines-5.21.0/lib/libquery_engine.node, resolved by PRISMA_QUERY_ENGINE_LIBRARY)
Schema Engine           : schema-engine-cli 0000000000000000000000000000000000000000 (at ../../nix/store/6clyqkisnl9a142d3blx6mxp1mhxwcnm-prisma-engines-5.21.0/bin/schema-engine, resolved by PRISMA_SCHEMA_ENGINE_BINARY)
Schema Wasm             : @prisma/prisma-schema-wasm 5.21.0-36.08713a93b99d58f31485621c634b04983ae01d95
Default Engines Hash    : 08713a93b99d58f31485621c634b04983ae01d95
Studio                  : 0.503.0
```
