From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dynamodb-local: init at 2023-12-14
Date: Wed, 03 Jan 2024 09:17:13 +0000
Message-ID: <278446.rc1440224203@nixpkgs.nixlore.dev>
In-Reply-To: <278446.patch.9e2c7ce1e620@nixpkgs.nixlore.dev>
References: <278446@nixpkgs.nixlore.dev> <278446.patch.9e2c7ce1e620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278446#discussion_r1440224203
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dy/dynamodb-local/package.nix b/pkgs/by-name/dy/dynamodb-local/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/share/dynamo-db-local
> +    cp -r DynamoDBLocal* $out/share/dynamo-db-local
> +
> +    makeBinaryWrapper ${jre}/bin/java $out/bin/dynamo-db-local \

How about keeping the same name as in `pname` ?

Basically, replacing `dynamo-db-local` by `dynamodb-local`.
