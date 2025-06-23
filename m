From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: refactor meta section part 2
Date: Mon, 23 Jun 2025 03:50:41 +0000
Message-ID: <419146.rc2160666033@nixpkgs.nixlore.dev>
In-Reply-To: <419146.patch.33c8949e5f04@nixpkgs.nixlore.dev>
References: <419146@nixpkgs.nixlore.dev> <419146.patch.33c8949e5f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419146#discussion_r2160666033
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adapta-gtk-theme/package.nix b/pkgs/by-name/ad/adapta-gtk-theme/package.nix
> @@ -54,14 +54,14 @@ stdenv.mkDerivation rec {
> [...]
> +    license = with lib.licenses; [
>        gpl2
>        cc-by-sa-30
>      ];
> -    platforms = platforms.linux;
> -    maintainers = [ maintainers.romildo ];
> +    platforms = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [ maintainers.romildo ];

```suggestion
    maintainers = with lib.maintainers; [ romildo ];
```
