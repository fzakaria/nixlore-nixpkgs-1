From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] kraken2: init at 2.1.5
Date: Mon, 21 Apr 2025 07:53:42 +0000
Message-ID: <400460.rc2052095910@nixpkgs.nixlore.dev>
In-Reply-To: <400460.r2780746207@nixpkgs.nixlore.dev>
References: <400460@nixpkgs.nixlore.dev> <400460.r2780746207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400460#discussion_r2052095910
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kraken2/package.nix b/pkgs/by-name/kr/kraken2/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +      The second version of the Kraken taxonomic sequence classification system, 
> +      using exact k-mer matches to achieve high accuracy and fast classification speeds.
> +    '';
> +    homepage = "https://ccb.jhu.edu/software/kraken2/";
> +    license = licenses.mit;
> +    platforms = platforms.unix;
> +    maintainers = [ maintainers.cardealerT maintainers.A1egator];
> +  };

```suggestion
  meta = {
    description = ''
      The second version of the Kraken taxonomic sequence classification system, 
      using exact k-mer matches to achieve high accuracy and fast classification speeds.
    '';
    homepage = "https://ccb.jhu.edu/software/kraken2/";
    changelog = "https://github.com/DerrickWood/kraken2/releases/tag/v${finalAttrs.version}";
    license = lib.licenses.mit;
    platforms = platforms.unix;
    maintainers = with lib.maintainers; [
      cardealerT
      A1egator
    ];
  };
```
`with lib;` increases eval time, which is no good, use `with` for smaller namespaces, like `lib.maintainers`
