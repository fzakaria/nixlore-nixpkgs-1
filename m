From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autobrr: init at 1.57.0
Date: Tue, 14 Jan 2025 14:02:33 +0000
Message-ID: <287593.rc1914866162@nixpkgs.nixlore.dev>
In-Reply-To: <287593.patch.445d7f2f8252@nixpkgs.nixlore.dev>
References: <287593@nixpkgs.nixlore.dev> <287593.patch.445d7f2f8252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287593#discussion_r1914866162
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autobrr/package.nix b/pkgs/by-name/au/autobrr/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  meta = {
> +    description = "Modern, easy to use download automation for torrents and usenet";
> +    license = lib.licenses.gpl2Plus;
> +    homepage = "https://autobrr.com/";
> +    changelog = "https://autobrr.com/release-notes/v${version}";
> +    maintainers = with lib.maintainers; [ av-gal ];
> +    mainProgram = "autobrr";
> +    platforms = with lib.platforms; darwin ++ freebsd ++ linux ++ windows;

```suggestion
    platforms = with lib.platforms; darwin ++ freebsd ++ linux;
```
Does not cross-compile to Windows.
`certstore/certstore_windows.go:640:29: cannot convert cmsg (variable of type *_Ctype_char) to type _Ctype_HLOCAL`
