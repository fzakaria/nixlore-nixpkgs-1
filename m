From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dynamodb-local: init at 2023-12-14
Date: Wed, 03 Jan 2024 09:49:04 +0000
Message-ID: <278446.rc1440254232@nixpkgs.nixlore.dev>
In-Reply-To: <278446.rc1440249547@nixpkgs.nixlore.dev>
References: <278446@nixpkgs.nixlore.dev> <278446.rc1440249547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278446#discussion_r1440254232
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dy/dynamodb-local/package.nix b/pkgs/by-name/dy/dynamodb-local/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/share/${finalAttrs.pname}
> +    cp -r DynamoDBLocal* $out/share/${finalAttrs.pname}
> +
> +    makeBinaryWrapper ${jre}/bin/java $out/bin/${finalAttrs.pname} \
> +      --add-flags "-jar $out/share/${finalAttrs.pname}/DynamoDBLocal.jar"

also in mainProgram write the literal?
