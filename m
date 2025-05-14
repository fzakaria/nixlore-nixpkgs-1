From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memos: 0.13.2 -> 0.24.2, move to by-name, adopt
Date: Wed, 14 May 2025 19:11:22 +0000
Message-ID: <405121.rc2089571972@nixpkgs.nixlore.dev>
In-Reply-To: <405121.patch.29373c41f0bf@nixpkgs.nixlore.dev>
References: <405121@nixpkgs.nixlore.dev> <405121.patch.29373c41f0bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405121#discussion_r2089571972
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/memos/package.nix b/pkgs/by-name/me/memos/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +      cacert
> +      grpc-gateway
> +      protoc-gen-go
> +      protoc-gen-go-grpc
> +      protoc-gen-validate
> +    ];
> +
> +    buildPhase = ''

All overriden phases should run the hooks. e.g. add `runHook preBuild` and `runHook postBuild` here
