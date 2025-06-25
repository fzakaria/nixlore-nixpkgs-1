From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stormchecker: init at 1.10.0
Date: Wed, 25 Jun 2025 06:39:55 +0000
Message-ID: <419571.rc2165917408@nixpkgs.nixlore.dev>
In-Reply-To: <419571.patch.ba437568ff89@nixpkgs.nixlore.dev>
References: <419571@nixpkgs.nixlore.dev> <419571.patch.ba437568ff89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419571#discussion_r2165917408
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stormchecker/package.nix b/pkgs/by-name/st/stormchecker/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +    license = licenses.gpl3Plus;
> +    maintainers = [ maintainers.astrobeastie ];
> +    platforms = platforms.linux ++ platforms.darwin;
> +    longDescription = ''
> +      Storm is a C++20 probabilistic model checker supporting various engines,
> +      input languages (PRISM, JANI, etc.), LTL/PCTL/CSL, and includes stormpy bindings.
> +    '';
> +  };

```suggestion
  meta = {
    description = "Storm: modern probabilistic model checker";
    homepage = "https://www.stormchecker.org/";
    license = lib.licenses.gpl3Plus;
    maintainers = with lib.maintainers; [
      astrobeastie
    ];
    platforms = lib.platforms.unix;
    longDescription = ''
      Storm is a C++20 probabilistic model checker supporting various engines,
      input languages (PRISM, JANI, etc.), LTL/PCTL/CSL, and includes stormpy bindings.
    '';
  };
```
