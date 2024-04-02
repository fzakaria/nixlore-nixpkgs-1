From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-autoinherit: init at 0.1.3
Date: Tue, 02 Apr 2024 11:21:06 +0000
Message-ID: <299925.rc1547667950@nixpkgs.nixlore.dev>
In-Reply-To: <299925.patch.10448c0fe31c@nixpkgs.nixlore.dev>
References: <299925@nixpkgs.nixlore.dev> <299925.patch.10448c0fe31c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299925#discussion_r1547667950
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-autoinherit/package.nix b/pkgs/by-name/ca/cargo-autoinherit/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  cargoHash = "sha256-9hhrVkC1xB2E/vatkiM4PIJyXq+0GDoqlgXZXc8WehU=";
> +
> +  meta = with lib; {
> +    description = "(Auto)DRY for your Rust dependencies";
> +    homepage = "https://github.com/mainmatter/cargo-autoinherit";
> +    license = with licenses; [ asl20 /* OR */ mit ];
> +    platforms = platforms.linux; # not tested on others

```suggestion
    platforms = platforms.unix;
```

Would be fine. If you find it failing to build on CI (ofBorg/Hydra), just mark it as broken
