From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sigil: wrap qt app properly and move to by-name
Date: Sun, 06 Apr 2025 09:33:05 +0000
Message-ID: <396355.rc2030095384@nixpkgs.nixlore.dev>
In-Reply-To: <396355.patch.1d0a149c5c25@nixpkgs.nixlore.dev>
References: <396355@nixpkgs.nixlore.dev> <396355.patch.1d0a149c5c25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396355#discussion_r2030095384
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sigil/package.nix b/pkgs/by-name/si/sigil/package.nix
> @@ -30,37 +26,47 @@ stdenv.mkDerivation rec {
> [...]
> -       ''${qtWrapperArgs[@]}
> +    qtWrapperArgs+=(--prefix PYTHONPATH : "$PYTHONPATH")
>    '';
>  
>    meta = {
>      description = "Free, open source, multi-platform ebook (ePub) editor";
>      homepage = "https://github.com/Sigil-Ebook/Sigil/";
>      license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Plus;
```
