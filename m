From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensta: init at 0-unstable-2025-04-24
Date: Fri, 25 Apr 2025 10:01:35 +0000
Message-ID: <401446.rc2059944875@nixpkgs.nixlore.dev>
In-Reply-To: <401446.patch.505b0253a1de@nixpkgs.nixlore.dev>
References: <401446@nixpkgs.nixlore.dev> <401446.patch.505b0253a1de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401446#discussion_r2059944875
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensta/package.nix b/pkgs/by-name/op/opensta/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  meta = with lib; {
> +    description = "A gate‑level static timing verifier";
> +    homepage = "https://github.com/parallaxsw/OpenSTA";
> +    license = licenses.gpl3Plus;
> +    maintainers = [ maintainers.fayalalebrun ];
> +    platforms = platforms.unix;
> +  };
> +}

Use of `with lib;` is generally frowned upon these days.

```suggestion
  meta = {
    description = "A gate‑level static timing verifier";
    homepage = "https://github.com/parallaxsw/OpenSTA";
    license = lib.licenses.gpl3Plus;
    maintainers = with lib.maintainers; [ fayalalebrun ];
    platforms = lib.platforms.unix;
  };
}
```
