From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basalt-monado: init at 0-unstable-2024-06-21
Date: Wed, 08 May 2024 16:08:40 +0000
Message-ID: <295107.rc1594285086@nixpkgs.nixlore.dev>
In-Reply-To: <295107.patch.f3d063820018@nixpkgs.nixlore.dev>
References: <295107@nixpkgs.nixlore.dev> <295107.patch.f3d063820018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295107#discussion_r1594285086
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basalt-monado/package.nix b/pkgs/by-name/ba/basalt-monado/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +  meta = {
> +    description = "A fork of Basalt improved for tracking XR devices with Monado";
> +    homepage = "https://gitlab.freedesktop.org/mateosss/basalt";
> +    license = lib.licenses.bsd3;
> +    mainProgram = "basalt_vio";
> +    maintainers = [ lib.maintainers.locochoco ];
> +    platforms = lib.platforms.all;
> +  };

Typically `meta` is formatted like so:

```suggestion
  meta = with lib; {
    description = "A fork of Basalt improved for tracking XR devices with Monado";
    homepage = "https://gitlab.freedesktop.org/mateosss/basalt";
    license = licenses.bsd3;
    mainProgram = "basalt_vio";
    maintainers = with maintainers; [ locochoco ];
    platforms = platforms.all;
  };
```
