From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update papers, fix libspelling to have gktsourceview5 in propagatedBuildInputs
Date: Tue, 13 May 2025 16:53:14 +0000
Message-ID: <406778.rc2087259755@nixpkgs.nixlore.dev>
In-Reply-To: <406778.patch.8f10c7d447ed@nixpkgs.nixlore.dev>
References: <406778@nixpkgs.nixlore.dev> <406778.patch.8f10c7d447ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406778#discussion_r2087259755
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libspelling/package.nix b/pkgs/by-name/li/libspelling/package.nix
> @@ -44,12 +44,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    gtksourceview5
>      enchant
>      icu
>      libsysprof-capture
>    ];
>  
> +  propagatedBuildInputs = [
> +    gtksourceview5

Note that it lists `Requires: gio-2.0, gtk4, gtksourceview-5` so for completeness sake, it should be:

```suggestion
    # Listed in `Requires` key of `libspelling-1.pc`
    glib
    gtk4
    gtksourceview5
```

Also please include a comment with explanation.
