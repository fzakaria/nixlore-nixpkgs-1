From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfig: 3.2.9 -> 3.2.9a
Date: Mon, 10 Mar 2025 07:23:05 +0000
Message-ID: <388439.rc1986732002@nixpkgs.nixlore.dev>
In-Reply-To: <388439.patch.92c0bc88a91f@nixpkgs.nixlore.dev>
References: <388439@nixpkgs.nixlore.dev> <388439.patch.92c0bc88a91f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388439#discussion_r1986732002
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xf/xfig/package.nix b/pkgs/by-name/xf/xfig/package.nix
> @@ -39,8 +39,8 @@ stdenv.mkDerivation rec {
>    ];
>  
>    postPatch = ''
> -    substituteInPlace src/main.c --replace '"fig2dev"' '"${fig2dev}/bin/fig2dev"'
> -    substituteInPlace xfig.desktop --replace "/usr/bin/" "$out/bin/"
> +    substituteInPlace src/main.c --replace-fail '"fig2dev"' '"${fig2dev}/bin/fig2dev"'
> +    substituteInPlace org.xfig.xfig.desktop --replace-fail "Exec=xfig" "Exec=$out/bin/xfig"

.desktop files should not hard link a binary, see #308324 for information on why.

```suggestion
```
