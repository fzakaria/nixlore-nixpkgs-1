From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoPatchelfHook: expose script as top level package
Date: Sat, 07 Sep 2024 15:50:09 +0000
Message-ID: <340162.rc1748490557@nixpkgs.nixlore.dev>
In-Reply-To: <340162.rc1747607132@nixpkgs.nixlore.dev>
References: <340162@nixpkgs.nixlore.dev> <340162.rc1747607132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340162#discussion_r1748490557
X-GitHub-Login: eclairevoyant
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

Limiting it to linux is probably fine, patchelf isn't used on other platforms, but we'd have to ensure it doesn't break darwin packages which use the hook on linux
