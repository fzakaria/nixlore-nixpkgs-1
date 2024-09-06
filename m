From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoPatchelfHook: expose script as top level package
Date: Fri, 06 Sep 2024 19:15:02 +0000
Message-ID: <340162.rc1747607132@nixpkgs.nixlore.dev>
In-Reply-To: <340162.patch.567bd7c6a61c@nixpkgs.nixlore.dev>
References: <340162@nixpkgs.nixlore.dev> <340162.patch.567bd7c6a61c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340162#discussion_r1747607132
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-patchelf/package.nix b/pkgs/by-name/au/auto-patchelf/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Automatically patch ELF binaries using patchelf";
> +    mainProgram = "auto-patchelf";
> +    license = licenses.mit;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ Scrumplex ];
> +  };

```suggestion
  meta = {
    description = "Automatically patch ELF binaries using patchelf";
    mainProgram = "auto-patchelf";
    license = lib.licenses.mit;
    platforms = lib.platforms.any;
    maintainers = with lib.maintainers; [ Scrumplex ];
  };
```

Removes a `with lib;` and fixes `platforms` entry.

Might also be worth adding auto-patchelf's authors as mainatainers. I'll leave that up to them. If you want, also feel free to add me as a maintainer.
