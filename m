From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stackblur-go: init at 1.1.0
Date: Wed, 08 May 2024 23:18:12 +0000
Message-ID: <309117.rc1594799244@nixpkgs.nixlore.dev>
In-Reply-To: <309117.rc1593943988@nixpkgs.nixlore.dev>
References: <309117@nixpkgs.nixlore.dev> <309117.rc1593943988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309117#discussion_r1594799244
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stackblur-go/package.nix b/pkgs/by-name/st/stackblur-go/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A fast, almost Gaussian Blur implementation in Go";
> +    homepage = "https://github.com/esimov/stackblur-go";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ sodiboo ];
> +    mainProgram = "stackblur";
> +  };

Thanks for your reply. I understand your opinion, `meta` in stackblur-go certainly only contains `lib` identifiers. However, I think `meta` can be extended to include other fields that can access other identifiers within its scope (e.g. `meta.broken` and `meta.homepage`, etc.), on the other hand `meta.maintainers` hardly contains them. Considering that other properties will be added in the future, I think using `lib.licenses` without `with lib;` contributes to long-term maintainability.
Although, to be honest, I have only recently read 293767 and started reviewing nixpkgs, so I may be misreading it, I feel the point that using `with lib;` for `meta` is too broad is a legitimate one.

Of course, more discussion is needed on whether these changes help the project, and I welcome your opinions.
