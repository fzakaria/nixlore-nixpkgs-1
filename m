From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwlb: init at 0-unstable-2024-05-17
Date: Tue, 09 Jul 2024 13:49:49 +0000
Message-ID: <325656.rc1670568369@nixpkgs.nixlore.dev>
In-Reply-To: <325656.patch.69df11a3d138@nixpkgs.nixlore.dev>
References: <325656@nixpkgs.nixlore.dev> <325656.patch.69df11a3d138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325656#discussion_r1670568369
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dw/dwlb/package.nix b/pkgs/by-name/dw/dwlb/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  installPhase = "make PREFIX=$out install";
> +
> +  meta = with lib; {
> +    description = "A fast, feature-complete bar for dwl";
> +    license = licenses.gpl3;
> +    maintainers = [ maintainers.lonyelon ];
> +    platforms = platforms.linux;

```suggestion
  meta = {
    description = "A fast, feature-complete bar for dwl";
    license = lib.licenses.gpl3;
    maintainers = with lib.maintainers; [ lonyelon ];
    platforms = platforms.linux;
```

This is a nit on my side but `with lib;` is discouraged on `meta`.

Also please add `mainProgram` field in your case it should be `mainProgram = "dwlb";`
