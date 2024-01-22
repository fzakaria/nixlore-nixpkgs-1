From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbfio: init at 20221025
Date: Mon, 22 Jan 2024 00:43:01 +0000
Message-ID: <278343.rc1461243963@nixpkgs.nixlore.dev>
In-Reply-To: <278343@nixpkgs.nixlore.dev>
References: <278343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278343#discussion_r1461243963
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbfio/default.nix b/pkgs/development/libraries/libbfio/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  buildInputs = [ gettext libtool ];
> +
> +  meta = {
> +    description = "Library to provide basic file input/output abstraction";
> +    homepage = "https://github.com/libyal/libbfio";
> +    license = lib.licenses.lgpl3;
> +    maintainers = with lib.maintainers; [ d3vil0p3r ];
> +    platforms = lib.platforms.unix;

According to upstream docs, this package supports windows as well.

```suggestion
    platforms = with lib.platforms; unix ++ windows;
```
