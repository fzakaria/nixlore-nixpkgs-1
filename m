From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spectral-language-server: init at 1.0.8
Date: Mon, 08 Apr 2024 13:41:07 +0000
Message-ID: <301730.rc1555868946@nixpkgs.nixlore.dev>
In-Reply-To: <301730.patch.ef0d7b755bbf@nixpkgs.nixlore.dev>
References: <301730@nixpkgs.nixlore.dev> <301730.patch.ef0d7b755bbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301730#discussion_r1555868946
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spectral-language-server/package.nix b/pkgs/by-name/sp/spectral-language-server/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +    nativeBuildInputs = [ typescript jq ];
> +
> +    buildPhase = ''
> +      runHook preBuild
> +      cp server/tsconfig.json server/tsconfig.json.bak
> +      jq '.compilerOptions += {"module": "NodeNext", "moduleResolution": "NodeNext"}' server/tsconfig.json.bak > server/tsconfig.json
> +

We usually make the patch and apply it in the patch phase.
Using `jq` is fine, but these lines should go to the `postPatch` phase.
