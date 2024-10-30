From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video-compare: init at 20250223
Date: Wed, 30 Oct 2024 09:49:51 +0000
Message-ID: <341767.rc1822244554@nixpkgs.nixlore.dev>
In-Reply-To: <341767.patch.2484da95b615@nixpkgs.nixlore.dev>
References: <341767@nixpkgs.nixlore.dev> <341767.patch.2484da95b615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341767#discussion_r1822244554
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/video-compare/package.nix b/pkgs/by-name/vi/video-compare/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/pixop/video-compare";
> +    description = "Split screen video comparison tool";
> +    maintainers = with maintainers; [ orivej ];
> +    license = licenses.gpl2;
> +    platforms = platforms.linux;
> +  };

```suggestion
  meta = {
    homepage = "https://github.com/pixop/video-compare";
    description = "Split screen video comparison tool";
    maintainers = with lib.maintainers; [ orivej ];
    license = lib.licenses.gpl2;
    platforms = lib.platforms.linux;
    mainProgram = "video-compare";
  };
```
