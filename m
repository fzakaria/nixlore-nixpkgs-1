From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaak: added darwin support; fix version
Date: Wed, 11 Jun 2025 12:02:46 +0000
Message-ID: <409672.rc2139958028@nixpkgs.nixlore.dev>
In-Reply-To: <409672.rc2139952377@nixpkgs.nixlore.dev>
References: <409672@nixpkgs.nixlore.dev> <409672.rc2139952377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409672#discussion_r2139958028
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix
> @@ -54,33 +55,48 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +        }
> +        .${stdenv.hostPlatform.system};
> +    in
> +    ''
> +      mkdir -p src-tauri/vendored/node
> +      ln -s ${nodejs}/bin/node src-tauri/vendored/node/yaaknode-${archPlatforms}
> +      mkdir -p src-tauri/vendored/protoc
> +      ln -s ${protobuf}/bin/protoc src-tauri/vendored/protoc/yaakprotoc-${archPlatforms}

```
nix-repl> (lib.systems.elaborate "x86_64-linux").config
"x86_64-unknown-linux-gnu"

nix-repl> (lib.systems.elaborate "aarch64-linux").config
"aarch64-unknown-linux-gnu"

nix-repl> (lib.systems.elaborate "x86_64-darwin").config 
"x86_64-apple-darwin"

nix-repl> (lib.systems.elaborate "aarch64-darwin").config
"arm64-apple-darwin"
```

Well, doesn't look like correct on aarch64 though
