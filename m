From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stackblur-go: init at 1.1.0
Date: Wed, 08 May 2024 16:14:15 +0000
Message-ID: <309117.rc1594292330@nixpkgs.nixlore.dev>
In-Reply-To: <309117.rc1593943988@nixpkgs.nixlore.dev>
References: <309117@nixpkgs.nixlore.dev> <309117.rc1593943988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309117#discussion_r1594292330
X-GitHub-Login: sodiboo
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

Hm, i was vaguely aware of this being discouraged, but i had understood it as though nixpkgs encourages `meta = with lib;`, since i've seen a lot of packages do exactly that, including some i've worked on [[1]](https://github.com/NixOS/nixpkgs/blob/731666d8d7b536cb09deec240dfba3fa1c058ca2/pkgs/by-name/ni/niri/package.nix#L80) [[2]](https://github.com/NixOS/nixpkgs/blob/731666d8d7b536cb09deec240dfba3fa1c058ca2/pkgs/games/simutrans/default.nix#L155).

In this case, i feel it's probably fine? it's obvious enough where `licenses` and `maintainers` comes from and there are literally no other identifiers within its scope (except `sodiboo` but that one is even more obvious). I could change it i guess, but it just feels like changing it for the sake of changing it?
