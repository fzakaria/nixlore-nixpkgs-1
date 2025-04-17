From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bemenu: add darwin platform
Date: Thu, 17 Apr 2025 09:00:37 +0000
Message-ID: <397591.rc2048542406@nixpkgs.nixlore.dev>
In-Reply-To: <397591.patch.fd39404632a8@nixpkgs.nixlore.dev>
References: <397591@nixpkgs.nixlore.dev> <397591.patch.fd39404632a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397591#discussion_r2048542406
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bemenu/package.nix b/pkgs/by-name/be/bemenu/package.nix
> @@ -9,13 +9,14 @@
>    harfbuzz,
>    pkg-config,
>    scdoc,
> +  makeWrapper,
>    ncursesSupport ? true,
>    ncurses,
> -  waylandSupport ? true,
> +  waylandSupport ? (true && stdenv.hostPlatform.isLinux),

```suggestion
  waylandSupport ? stdenv.hostPlatform.isLinux,
```
