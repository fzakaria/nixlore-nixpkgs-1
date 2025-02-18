From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] age-plugin-xwing: init at 0.2.0
Date: Tue, 18 Feb 2025 17:12:28 +0000
Message-ID: <380587.rc1960168247@nixpkgs.nixlore.dev>
In-Reply-To: <380587.r2624325731@nixpkgs.nixlore.dev>
References: <380587@nixpkgs.nixlore.dev> <380587.r2624325731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380587#discussion_r1960168247
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/age-plugin-xwing/package.nix b/pkgs/by-name/ag/age-plugin-xwing/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "X-Wing plugin for age";
> +    homepage = "https://github.com/Rixxc/age-plugin-xwing";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ rixxc ];
> +    mainProgram = "age-plugin-xwing";
> +  };

```suggestion
  meta = {
    description = "X-Wing plugin for age";
    homepage = "https://github.com/Rixxc/age-plugin-xwing";
    license = with lib.licenses; [ mit ];
    maintainers = with lib.maintainers; [ rixxc ];
    mainProgram = "age-plugin-xwing";
  };
```

Please try to avoid using large scopes like 'with lib,' as they may cause confusion
