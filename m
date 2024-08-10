From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add ypbind-mt package
Date: Sat, 10 Aug 2024 15:27:32 +0000
Message-ID: <333099.rc1712662908@nixpkgs.nixlore.dev>
In-Reply-To: <333099.patch.a62ec9ed4870@nixpkgs.nixlore.dev>
References: <333099@nixpkgs.nixlore.dev> <333099.patch.a62ec9ed4870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333099#discussion_r1712662908
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yp/ypbind-mt/package.nix b/pkgs/by-name/yp/ypbind-mt/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    description = "Multithreaded daemon maintaining the NIS binding informations.";
> +    homepage = "https://github.com/thkukuk/ypbind-mt";
> +    changelog = "https://github.com/thkukuk/ypbind-mt/blob/master/NEWS";
> +    license = licenses.gpl2;
> +    platforms = platforms.linux;
> +    mainProgram = "ypbind";
> +    maintainers = with maintainers; [ BarrOff ];
> +  };

```suggestion
  meta = {
    description = "Multithreaded daemon maintaining the NIS binding informations.";
    homepage = "https://github.com/thkukuk/ypbind-mt";
    changelog = "https://github.com/thkukuk/ypbind-mt/blob/master/NEWS";
    license = lib.licenses.gpl2Plus;
    mainProgram = "ypbind";
    maintainers = with lib.maintainers; [ BarrOff ];
    platforms = lib.platforms.linux;
  };
```
