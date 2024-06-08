From: "0x61nas" <0x61nas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] journalist: init at 1.0.0-unstable-2024-05-28
Date: Sat, 08 Jun 2024 23:20:47 +0000
Message-ID: <318324.rc1632130955@nixpkgs.nixlore.dev>
In-Reply-To: <318324.patch.b3c4da5cdf8b@nixpkgs.nixlore.dev>
References: <318324@nixpkgs.nixlore.dev> <318324.patch.b3c4da5cdf8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318324#discussion_r1632130955
X-GitHub-Login: 0x61nas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/journalist/package.nix b/pkgs/by-name/jo/journalist/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "An RSS aggregator";
> +    homepage = "https://github.com/mrusme/journalist";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ moraxyc ];
> +    mainProgram = "journalist";

```suggestion
    mainProgram = "journalist";
    platforms = with lib.platforms; unix ++ windows;
    broken = stdenv.isDarwin; # needing some apple_sdk packages
```
