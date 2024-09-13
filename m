From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] instant-scala: init at 0.1.0
Date: Fri, 13 Sep 2024 09:16:49 +0000
Message-ID: <337451.rc1758502909@nixpkgs.nixlore.dev>
In-Reply-To: <337451.rc1757691780@nixpkgs.nixlore.dev>
References: <337451@nixpkgs.nixlore.dev> <337451.rc1757691780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337451#discussion_r1758502909
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/instant-scala/package.nix b/pkgs/by-name/in/instant-scala/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    bash
> +    scala-cli
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ${finalAttrs.pname} $out/bin/${finalAttrs.pname}
> +    chmod +x $out/bin/${finalAttrs.pname}

That's OK. The reason why don't use pname is for override. If we override pname. Build  will fail.
