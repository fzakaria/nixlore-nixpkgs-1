From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cljstyle: init at 0.17.642
Date: Thu, 13 Feb 2025 17:58:41 +0000
Message-ID: <381461.rc1954980016@nixpkgs.nixlore.dev>
In-Reply-To: <381461.patch.4f2c2da3956c@nixpkgs.nixlore.dev>
References: <381461@nixpkgs.nixlore.dev> <381461.patch.4f2c2da3956c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381461#discussion_r1954980016
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cljstyle/package.nix b/pkgs/by-name/cl/cljstyle/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  meta = with lib; {
> +    description = "A tool for formatting Clojure code";
> +    homepage = "https://github.com/greglook/cljstyle";
> +    sourceProvenance = [ sourceTypes.binaryBytecode ];
> +    license = licenses.epl10;
> +    changelog = "https://github.com/greglook/cljstyle/blob/${version}/CHANGELOG.md";
> +    maintainers = [ maintainers.psyclyx ];
> +  };

```suggestion
  meta = {
    description = "Tool for formatting Clojure code";
    homepage = "https://github.com/greglook/cljstyle";
    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
    license = lib.licenses.epl10;
    changelog = "https://github.com/greglook/cljstyle/blob/${version}/CHANGELOG.md";
    maintainers = with lib.maintainers; [ psyclyx ];
  };
```
> Not start with the definite or an indefinite article.

Referrer: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

Please try to avoid using large scopes like 'with lib,' as they may cause confusion
