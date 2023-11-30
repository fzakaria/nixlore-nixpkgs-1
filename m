From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafx2: fixup desktop file
Date: Thu, 30 Nov 2023 04:21:45 +0000
Message-ID: <271093.rc1410137424@nixpkgs.nixlore.dev>
In-Reply-To: <271093.patch.dc23ea8ce1c0@nixpkgs.nixlore.dev>
References: <271093@nixpkgs.nixlore.dev> <271093.patch.dc23ea8ce1c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271093#discussion_r1410137424
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/grafx2/default.nix b/pkgs/applications/graphics/grafx2/default.nix
> @@ -12,17 +13,28 @@
> [...]
> -    name = "${pname}-${version}.tar.gz";
>      hash = "sha256-KdY7GUhQp/Q7t/ktLPGxI66ZHy2gDAffn2yB5pmcJCM=";
>    };
>  
> -  nativeBuildInputs = [ pkg-config ];
> +  postPatch = ''
> +    substituteInPlace misc/unix/grafx2.desktop \
> +      --replace "Icon=grafx2" "Icon=grafx2-sdl"

I think you mean `Exec` not `Icon`. I don't use a proper DE but I have constructed the following command to test the desktop file:

```
nix shell .#grafx2 -c \
    nix run nixpkgs#dex -- \
        $(nix build --print-out-paths .#grafx2|tail -n1)/share/applications/grafx2.desktop
```

---

The fact that the upstream .desktop file references `grafx2` and not `grafx2-sdl` does intrigue me. I wonder if renaming the binary was the right way to go all along. Oh well, a bit too late now.
