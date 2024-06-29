From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alfis: 0.8.4 -> 0.8.4-unstable-2024-03-08
Date: Sat, 29 Jun 2024 20:05:54 +0000
Message-ID: <323394.rc1659970315@nixpkgs.nixlore.dev>
In-Reply-To: <323394.patch.6240b5a56dae@nixpkgs.nixlore.dev>
References: <323394@nixpkgs.nixlore.dev> <323394.patch.6240b5a56dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323394#discussion_r1659970315
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/alfis/default.nix b/pkgs/applications/blockchains/alfis/default.nix
> @@ -1,62 +1,70 @@
> [...]
>      description = "Alternative Free Identity System";
>      homepage = "https://alfis.name";
> -    license = licenses.agpl3Only;
> -    maintainers = with maintainers; [ misuzu ];
> -    platforms = platforms.unix;
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [ misuzu ];
> +    platforms = lib.platforms.unix;

gui version doesn't build on macos.
```suggestion
    platforms = lib.platforms.unix;
    broken = withGui && stdenv.isDarwin;
```
