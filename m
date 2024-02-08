From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netease-cloud-music-gtk: 2.2.0 -> 2.3.0
Date: Thu, 08 Feb 2024 16:28:13 +0000
Message-ID: <287212.rc1483264757@nixpkgs.nixlore.dev>
In-Reply-To: <287212.patch.73c7533d0ff4@nixpkgs.nixlore.dev>
References: <287212@nixpkgs.nixlore.dev> <287212.patch.73c7533d0ff4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287212#discussion_r1483264757
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/netease-cloud-music-gtk/default.nix b/pkgs/applications/audio/netease-cloud-music-gtk/default.nix
> @@ -73,12 +76,17 @@ stdenv.mkDerivation rec {
> [...]
> +
>    meta = with lib; {
>      description = "A Rust + GTK based netease cloud music player";
>      homepage = "https://github.com/gmg137/netease-cloud-music-gtk";
>      license = licenses.gpl3Plus;
> -    maintainers = with maintainers; [ diffumist ];
> +    maintainers = with maintainers; [ diffumist aleksana ];
>      mainProgram = "netease-cloud-music-gtk4";

```suggestion
    mainProgram = "netease-cloud-music-gtk4";
    platforms = platforms.linux;
```

No rebuild even on aarch64-linux without `meta.platforms`.
