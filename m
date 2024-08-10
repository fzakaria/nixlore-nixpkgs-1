From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-es: 1.10.0 -> 2.0.0
Date: Sat, 10 Aug 2024 18:09:24 +0000
Message-ID: <333611.c2282231463@nixpkgs.nixlore.dev>
In-Reply-To: <333611@nixpkgs.nixlore.dev>
References: <333611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333611#issuecomment-2282231463
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package still has the same runtime error as I've noted here https://github.com/NixOS/nixpkgs/pull/243432#issuecomment-2186894801

Looking into this issue a bit I found that the symlinks to `@bufbuild/protoplugin` & some other `@bufbuild/` packages are broken:
`/nix/store/d0iaqxr6pngjpx5w9rxyfszkq8k41a7a-protoc-gen-es-2.0.0/lib/node_modules/protobuf-es/node_modules/@bufbuild/`

Not sure why this happens, for `protoc-gen-connect-es` those directories aren't empty and they also aren't symlinks.
