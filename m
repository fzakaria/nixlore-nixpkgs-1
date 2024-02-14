From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inochi-creator: init at 0.8.4, inochi-session: init at 0.8.3
Date: Wed, 14 Feb 2024 23:31:02 +0000
Message-ID: <288841.rc1490188148@nixpkgs.nixlore.dev>
In-Reply-To: <288841.r1881493002@nixpkgs.nixlore.dev>
References: <288841@nixpkgs.nixlore.dev> <288841.r1881493002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288841#discussion_r1490188148
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inochi-session/package.nix b/pkgs/by-name/in/inochi-session/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +  meta = {
> +    changelog = "https://github.com/Inochi2D/inochi-session/releases/tag/${finalAttrs.src.rev}";
> +    description = "An application that allows streaming with Inochi2D puppets";
> +    homepage = "https://inochi2d.com/";
> +    license = lib.licenses.bsd2;
> +    mainProgram = "inochi-session";
> +    maintainers = with lib.maintainers; [ tomasajt ];
> +    platforms = lib.platforms.linux; # darwin is supported by upstream, but has slightly different build steps

In this case I'd prefer

```suggestion
    platforms = with lib.platforms; linux ++ darwin;
    broken = stdenv.isDarwin; # darwin is supported by upstream, but has slightly different build steps
```
