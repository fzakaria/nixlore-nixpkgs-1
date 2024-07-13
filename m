From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basalt-monado: init at 0-unstable-2024-06-21
Date: Sat, 13 Jul 2024 14:26:33 +0000
Message-ID: <295107.rc1676834205@nixpkgs.nixlore.dev>
In-Reply-To: <295107.patch.f3d063820018@nixpkgs.nixlore.dev>
References: <295107@nixpkgs.nixlore.dev> <295107.patch.f3d063820018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295107#discussion_r1676834205
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basalt-monado/package.nix b/pkgs/by-name/ba/basalt-monado/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +  meta = with lib; {
> +    description = "A fork of Basalt improved for tracking XR devices with Monado";
> +    homepage = "https://gitlab.freedesktop.org/mateosss/basalt";
> +    license = licenses.bsd3;
> +    mainProgram = "basalt_vio";
> +    maintainers = [ maintainers.locochoco ];
> +    platforms = platforms.all;
> +  };

Nit: incorrect `platforms` and remove `with lib`.
```suggestion
  meta = {
    description = "A fork of Basalt improved for tracking XR devices with Monado";
    homepage = "https://gitlab.freedesktop.org/mateosss/basalt";
    license = lib.licenses.bsd3;
    mainProgram = "basalt_vio";
    maintainers = with lib.maintainers; [ locochoco ];
    platforms = lib.platforms.linux;
  };
```
