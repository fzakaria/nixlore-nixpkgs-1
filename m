From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sun, 07 Jul 2024 20:51:12 +0000
Message-ID: <272380.rc1667762997@nixpkgs.nixlore.dev>
In-Reply-To: <272380.patch.da8cbf47787a@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.patch.da8cbf47787a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1667762997
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
> @@ -261,9 +246,8 @@ stdenv.mkDerivation rec {
> [...]
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ chkno fgaz thekostins ];
> -    platforms = if enableClient then platforms.x86_64 else platforms.linux;
> -    # Hash mismatch on darwin:
> -    # https://github.com/NixOS/nixpkgs/pull/105590#issuecomment-737120293
> -    broken = stdenv.isDarwin;
> +    platforms = platforms.all;
> +    # alsa-lib is linux-only

```suggestion
    # TODO alsa-lib is linux-only, can the client be built without on Darwin? 
```
