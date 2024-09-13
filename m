From: "jatcwang" <jatcwang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] instant-scala: init at 0.1.0
Date: Fri, 13 Sep 2024 08:37:54 +0000
Message-ID: <337451.rc1758440362@nixpkgs.nixlore.dev>
In-Reply-To: <337451.rc1757691780@nixpkgs.nixlore.dev>
References: <337451@nixpkgs.nixlore.dev> <337451.rc1757691780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337451#discussion_r1758440362
X-GitHub-Login: jatcwang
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

That makes sense. What should I use instead? Sorry I'm not familiar with latest best practices.
I found https://github.com/NixOS/nixpkgs/issues/310373 but it doesn't seem obvious to me what I should use.
The official doc https://nixos.org/manual/nixpkgs/stable/ is using `rec` 🫨
