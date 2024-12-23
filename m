From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] manaplus: fix build, disable internalsdlgfx, move to by-name
Date: Mon, 23 Dec 2024 21:20:58 +0000
Message-ID: <366351.rc1896130323@nixpkgs.nixlore.dev>
In-Reply-To: <366351.patch.e888c89b283c@nixpkgs.nixlore.dev>
References: <366351@nixpkgs.nixlore.dev> <366351.patch.e888c89b283c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366351#discussion_r1896130323
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/manaplus/package.nix b/pkgs/by-name/ma/manaplus/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    maintainers = [ ];
> +    description = "Free OpenSource 2D MMORPG client";
> +    homepage = "https://manaplus.org/";
> +    license = lib.licenses.gpl2Plus;
> +    broken = stdenv.hostPlatform.isDarwin;

```suggestion
    badPlatforms = [
      # <Insert reason for breakage>
      lib.systems.inspect.patterns.isDarwin
    ];
```
Using `badPlatforms` creates a better error message.
