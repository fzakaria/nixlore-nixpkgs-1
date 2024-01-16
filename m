From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poptracker: init at 0.25.7
Date: Tue, 16 Jan 2024 05:58:07 +0000
Message-ID: <280039.rc1452958127@nixpkgs.nixlore.dev>
In-Reply-To: <280039.patch.33182b1d7316@nixpkgs.nixlore.dev>
References: <280039@nixpkgs.nixlore.dev> <280039.patch.33182b1d7316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280039#discussion_r1452958127
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poptracker/package.nix b/pkgs/by-name/po/poptracker/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  nativeBuildInputs = [
> +    SDL2
> +    SDL2_ttf
> +    SDL2_image
> +    openssl
> +    util-linux
> +    makeWrapper
> +  ];

```suggestion
  nativeBuildInputs = [
    makeWrapper
  ];
  
  buildInputs = [
    SDL2
    SDL2_ttf
    SDL2_image
    openssl
    util-linux
  ];
```
programs, hooks, which are used for the build go in nativeBuildInputs, things used by the build, like libraries to include / link to go in `buildInputs`
