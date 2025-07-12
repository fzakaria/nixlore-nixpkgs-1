From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deezer-enhanced: init at 1.3.0
Date: Sat, 12 Jul 2025 22:36:51 +0000
Message-ID: <424686.rc2202967142@nixpkgs.nixlore.dev>
In-Reply-To: <424686.patch.5b0ee73c31b0@nixpkgs.nixlore.dev>
References: <424686@nixpkgs.nixlore.dev> <424686.patch.5b0ee73c31b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424686#discussion_r2202967142
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deezer-enhanced/package.nix b/pkgs/by-name/de/deezer-enhanced/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/duzda/deezer-enhanced";
> +    description = "An unofficial application for Deezer with enhanced features";
> +    license = lib.licenses.mit;
> +    platforms = [ "x86_64-linux" ];
> +    mainPrograms = "deezer-enhanced";
> +    maintainers = with maintainers; [ minegameYTB ];
> +  };

```suggestion
  meta = {
    homepage = "https://github.com/duzda/deezer-enhanced";
    description = "Unofficial application for Deezer with enhanced features";
    license = lib.licenses.mit;
    platforms = [ "x86_64-linux" ];
    mainProgram = "deezer-enhanced";
    maintainers = with lib.maintainers; [ minegameYTB ];
  };
``` 

About `with lib;`: https://github.com/NixOS/nixpkgs/issues/208242
