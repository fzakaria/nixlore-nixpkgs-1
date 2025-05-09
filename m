From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: add a comment explaining why we can't use makeBinaryWrapper yet
Date: Fri, 09 May 2025 02:15:03 +0000
Message-ID: <404788.rc2080769522@nixpkgs.nixlore.dev>
In-Reply-To: <404788.patch.e7c281235d96@nixpkgs.nixlore.dev>
References: <404788@nixpkgs.nixlore.dev> <404788.patch.e7c281235d96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404788#discussion_r2080769522
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -285,7 +285,7 @@ let
>        );
>  
>        nativeBuildInputs = [
> -        makeWrapper
> +        makeShellWrapper
>          lndir
>          jq
>        ];

```suggestion
      ] ++ lib.optional stdenv.IsDarwin makeBinaryWrapper ++ lib.optional stdenv.isLinux makeShellWrapper;
```
