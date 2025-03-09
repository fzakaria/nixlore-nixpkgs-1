From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yetris: init at 2.1.0
Date: Sun, 09 Mar 2025 10:06:33 +0000
Message-ID: <388319.rc1986280716@nixpkgs.nixlore.dev>
In-Reply-To: <388319.patch.b80332114414@nixpkgs.nixlore.dev>
References: <388319@nixpkgs.nixlore.dev> <388319.patch.b80332114414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388319#discussion_r1986280716
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ye/yetris/package.nix b/pkgs/by-name/ye/yetris/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  makeFlags = [
> +    "PREFIX=${placeholder "out"}"
> +  ];
> +
> +  postInstall = ''
> +    cp -rv $out/games $out/bin
> +  '';

```suggestion
  makeFlags = [
    "PREFIX=${placeholder "out"}"
    "BINDIR=$(EXEC_PREFIX)/bin"
 ];
```
