From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Fri, 26 Jul 2024 08:41:12 +0000
Message-ID: <324127.rc1692715493@nixpkgs.nixlore.dev>
In-Reply-To: <324127.patch.2900bc2f17e6@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.patch.2900bc2f17e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1692715493
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -0,0 +1,316 @@
> [...]
> +  pkg-config,
> +  makeWrapper,
> +  cmake,
> +  curl,
> +  cacert,
> +  unzip,
> +  # runtime deps
> +  ffmpeg-full, # immich requires at least webp encoder from ffmpeg-full

https://github.com/NixOS/nixpkgs/pull/330056/ will be merged soon, please use `ffmpeg-headless.override { withWebp = true; }` for now; it'll become a no-op and can be removed after the other PR lands in master.
