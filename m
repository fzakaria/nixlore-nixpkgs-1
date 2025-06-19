From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxglove-studio: init at 2.37.0
Date: Thu, 19 Jun 2025 10:04:24 +0000
Message-ID: <417985.rc2156633324@nixpkgs.nixlore.dev>
In-Reply-To: <417985.patch.6f6eb93373d1@nixpkgs.nixlore.dev>
References: <417985@nixpkgs.nixlore.dev> <417985.patch.6f6eb93373d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417985#discussion_r2156633324
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxglove-studio/package.nix b/pkgs/by-name/fo/foxglove-studio/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +    changelog = "https://docs.foxglove.dev/changelog/foxglove/v${version}";
> +    description = "Foxglove is a visualization and observability platform for robotics.";
> +    downloadPage = "https://foxglove.dev/download";
> +    homepage = "https://foxglove.dev/";
> +    license = licenses.unfree;
> +    maintainers = with lib.maintainers; [ sascha8a ];
> +    platforms = [ "x86_64-linux" ];
> +  };

```suggestion
  meta = {
    changelog = "https://docs.foxglove.dev/changelog/foxglove/v${finalAttrs.version}";
    description = "Foxglove is a visualization and observability platform for robotics.";
    downloadPage = "https://foxglove.dev/download";
    homepage = "https://foxglove.dev/";
    license = lib.licenses.unfree;
    maintainers = with lib.maintainers; [ sascha8a ];
    platforms = [ "x86_64-linux" ];
  };
```
Avoid `with lib`, it's a large scope and it slows down eval
