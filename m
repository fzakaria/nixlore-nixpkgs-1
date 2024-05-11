From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: fix installing gdb scripts
Date: Sat, 11 May 2024 15:02:46 +0000
Message-ID: <310856.rc1597461780@nixpkgs.nixlore.dev>
In-Reply-To: <310856.patch.6ccd956fd4e8@nixpkgs.nixlore.dev>
References: <310856@nixpkgs.nixlore.dev> <310856.patch.6ccd956fd4e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310856#discussion_r1597461780
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
> @@ -208,6 +213,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    postInstall = ''
>      moveToOutput "share/glib-2.0" "$dev"
> +    # except gdb scripts
> +    mkdir -p $out/share/glib-2.0
> +    mv $dev/share/glib-2.0/gdb $out/share/glib-2.0

Does not the following work?

```suggestion
    moveToOutput "share/glib-2.0/gdb" "$out"
```
