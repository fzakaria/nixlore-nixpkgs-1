From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwaylandvideobridge: init at 0.2
Date: Mon, 16 Oct 2023 01:30:36 +0000
Message-ID: <261302.rc1360008470@nixpkgs.nixlore.dev>
In-Reply-To: <261302.patch.8bd1f2dbb3a1@nixpkgs.nixlore.dev>
References: <261302@nixpkgs.nixlore.dev> <261302.patch.8bd1f2dbb3a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261302#discussion_r1360008470
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/xwaylandvideobridge/default.nix b/pkgs/tools/wayland/xwaylandvideobridge/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Utility to allow streaming Wayland windows to X applications";
> +    homepage = "https://invent.kde.org/system/xwaylandvideobridge";
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ stepbrobd ];
> +    platforms = platforms.linux;
> +  };

```suggestion
  meta = {
    description = "Utility to allow streaming Wayland windows to X applications";
    homepage = "https://invent.kde.org/system/xwaylandvideobridge";
    license = lib.licenses.gpl2Plus;
    maintainers = with lib.maintainers; [ stepbrobd ];
    platforms = lib.platforms.linux;
    mainProgram = "xwaylandvideobridge";
  };
```
