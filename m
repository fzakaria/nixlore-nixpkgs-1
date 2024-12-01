From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gg-jj: init at 0.23.0
Date: Sun, 01 Dec 2024 03:00:20 +0000
Message-ID: <360354.rc1864714190@nixpkgs.nixlore.dev>
In-Reply-To: <360354.patch.65350680a0b8@nixpkgs.nixlore.dev>
References: <360354@nixpkgs.nixlore.dev> <360354.patch.65350680a0b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360354#discussion_r1864714190
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gg/gg-jj/package.nix b/pkgs/by-name/gg/gg-jj/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "GUI for the version control system Jujutsu";
> +    homepage = "https://github.com/gulbanana/gg";
> +    changelog = "https://github.com/gulbanana/gg/blob/${finalAttrs.src.rev}/CHANGELOG.md";
> +    license = with lib.licenses; [ asl20 ];
> +    platforms = with lib.platforms; linux ++ darwin ++ windows;

```suggestion
    platforms = with lib.platforms; linux ++ darwin;
```

`cargo-tauri.hook` only supports macOS and Linux
We could also probably inherit the platforms from there anyways
