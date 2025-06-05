From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doom64ex-minus: init at 1
Date: Thu, 05 Jun 2025 14:19:25 +0000
Message-ID: <303690.rc2128978940@nixpkgs.nixlore.dev>
In-Reply-To: <303690.patch.2e63e5e51d23@nixpkgs.nixlore.dev>
References: <303690@nixpkgs.nixlore.dev> <303690.patch.2e63e5e51d23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303690#discussion_r2128978940
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doom64ex-minus/package.nix b/pkgs/by-name/do/doom64ex-minus/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    makeFlagsArray+=("CC=$CC")
> +    buildFlagsArray+=('CFLAGS=-DDOOM_UNIX_INSTALL -DDOOM_UNIX_SYSTEM_DATADIR=\"$(out)/share/doom64ex-minus\"')
> +  '';
> +
> +  meta = {
> +    description = "Improved, modern version of Doom64EX";
> +    homepage = "https://git.sr.ht/~marcin-serwin/Doom64EX-Minus";
> +    license = lib.licenses.gpl2Only;

The package installs an unfree PWAD, I hope to get rid of it later but for now it's necessary.
```suggestion
    license = with lib.licenses; [ gpl2Plus unfree ];
```
