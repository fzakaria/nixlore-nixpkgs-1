From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust-parallel: init 1.18.1
Date: Sat, 17 Aug 2024 11:17:40 +0000
Message-ID: <334966.rc1720760689@nixpkgs.nixlore.dev>
In-Reply-To: <334966.patch.6dccc1a420a5@nixpkgs.nixlore.dev>
References: <334966@nixpkgs.nixlore.dev> <334966.patch.6dccc1a420a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334966#discussion_r1720760689
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rust-parallel/package.nix b/pkgs/by-name/ru/rust-parallel/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  meta = with lib; {
> +    description = "Fast command line app in rust/tokio to run commands in parallel. Similar interface to GNU parallel or xargs plus useful features.";
> +    homepage = "https://github.com/aaronriekenberg/rust-parallel";
> +    license = licenses.mit;
> +    mainProgram = "rust-parallel";
> +    maintainers = with maintainers; [ sedlund ];
> +    platforms = platforms.linux;
> +  };

```suggestion
  meta = {
    description = "Fast command line app in rust/tokio to run commands in parallel";
    homepage = "https://github.com/aaronriekenberg/rust-parallel";
    license = lib.licenses.mit;
    mainProgram = "rust-parallel";
    maintainers = with lib.maintainers; [ sedlund ];
    platforms = lib.platforms.linux;
  };
```

Description should be one sentence without period at the end. 
It's better to avoid `with lib`
