From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: add various has* flags useful for embedded systems
Date: Tue, 26 Nov 2024 13:45:25 +0000
Message-ID: <352629.rc1858571937@nixpkgs.nixlore.dev>
In-Reply-To: <352629.patch.d6e71a318d16@nixpkgs.nixlore.dev>
References: <352629@nixpkgs.nixlore.dev> <352629.patch.d6e71a318d16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352629#discussion_r1858571937
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -183,6 +183,26 @@ let
> [...]
> +      hasExceptions = !(final.isNone || final.isWasm);
> +
> +      # If there is no kernel (`isNone`) we assume no threads. WASM can
> +      # supposedly support threads in certain cases, so this might change in
> +      # the future.
> +      hasThreads = !(final.isNone || final.isWasm);
> +
> +      hasFilesystem = !(final.isNone || final.isWasm);

I think this is the only one without an example usecase.
