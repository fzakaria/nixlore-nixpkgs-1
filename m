From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg: add avs2/3 options
Date: Thu, 10 Oct 2024 23:27:03 +0000
Message-ID: <337010.rc1796217348@nixpkgs.nixlore.dev>
In-Reply-To: <337010.patch.2d6d7a58d88b@nixpkgs.nixlore.dev>
References: <337010@nixpkgs.nixlore.dev> <337010.patch.2d6d7a58d88b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337010#discussion_r1796217348
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xavs2/package.nix b/pkgs/by-name/xa/xavs2/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  postInstall =
> +    if (!stdenv.hostPlatform.isStatic) then
> +      ''
> +        rm $lib/lib/*.a
> +      ''
> +    else
> +      "";

Nit: `lib.optionalString`
