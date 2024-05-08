From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stackblur-go: init at 1.1.0
Date: Wed, 08 May 2024 12:23:51 +0000
Message-ID: <309117.rc1593943988@nixpkgs.nixlore.dev>
In-Reply-To: <309117.patch.c824630f080e@nixpkgs.nixlore.dev>
References: <309117@nixpkgs.nixlore.dev> <309117.patch.c824630f080e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309117#discussion_r1593943988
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

```suggestion
  meta = {
    description = "A fast, almost Gaussian Blur implementation in Go";
    homepage = "https://github.com/esimov/stackblur-go";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ sodiboo ];
    mainProgram = "stackblur";
  };
```

The use of `with lib;` is discouraged. ref: https://github.com/NixOS/nixpkgs/pull/293767
You can put `lib.licenses.mit` in `meta.license`, and others too.
