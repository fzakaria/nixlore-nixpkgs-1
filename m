From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ingrid-core: init at 1.3.1
Date: Fri, 28 Feb 2025 21:49:23 +0000
Message-ID: <372015.rc1976045901@nixpkgs.nixlore.dev>
In-Reply-To: <372015.patch.26f857790c3b@nixpkgs.nixlore.dev>
References: <372015@nixpkgs.nixlore.dev> <372015.patch.26f857790c3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372015#discussion_r1976045901
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/ingrid-core/package.nix b/pkgs/by-name/in/ingrid-core/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Crossword-generating library and CLI tool";
> +    homepage = "https://ingrid.cx";
> +    mainProgram = "ingrid_core";
> +    maintainers = with maintainers; [ nulladmin1 ];
> +    license = licenses.mit;
> +  };

`with lib` is a pattern, which we're trying to get rid of in nixpkgs.

Please do:

```suggestion
  meta = {
    description = "Crossword-generating library and CLI tool";
    homepage = "https://ingrid.cx";
    mainProgram = "ingrid_core";
    maintainers = with lib.maintainers; [ nulladmin1 ];
    license = lib.licenses.mit;
  };
```
