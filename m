From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raffi: init at 0.4.0
Date: Sat, 06 Jul 2024 23:42:34 +0000
Message-ID: <324393.rc1667494679@nixpkgs.nixlore.dev>
In-Reply-To: <324393.patch.56cfe4c4a498@nixpkgs.nixlore.dev>
References: <324393@nixpkgs.nixlore.dev> <324393.patch.56cfe4c4a498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324393#discussion_r1667494679
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raffi/package.nix b/pkgs/by-name/ra/raffi/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  meta = {
> +    description = "Fuzzel launcher based on yaml configuration";
> +    homepage = "https://github.com/chmouel/raffi";
> +    license = with lib.licenses; [ asl20 ];
> +    maintainers = with lib.maintainers; [ aos ];
> +    mainProgram = "raffi";
> +    platforms = with lib.platforms; linux;

```suggestion
    platforms = lib.platforms.linux;
```
nitpick but i prefer to not use `with` at all here as it's easy to hit some variable shadowing nonsense (i.e., you add `darwin` to these platforms but also introduce `darwin` as a top level argument)
