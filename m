From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] juliaup: init at v1.17.13
Date: Sat, 19 Apr 2025 07:45:10 +0000
Message-ID: <399988.rc2051423472@nixpkgs.nixlore.dev>
In-Reply-To: <399988.patch.03fbcc26eda4@nixpkgs.nixlore.dev>
References: <399988@nixpkgs.nixlore.dev> <399988.patch.03fbcc26eda4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399988#discussion_r2051423472
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/juliaup/package.nix b/pkgs/by-name/ju/juliaup/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Julia installer and version multiplexer";
> +    homepage = "https://github.com/JuliaLang/juliaup";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.reubenj ];
> +  };

```suggestion
  meta = {
    description = "Julia installer and version multiplexer";
    homepage = "https://github.com/JuliaLang/juliaup";
    changelog = "https://github.com/JuliaLang/juliaup/releases/tag/v${finalAttrs.version}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ reubenj ];
  };
```
Do not use `with lib;`, it slows down the eval time. The `maintainers` however can be formatted as `with lib.maintainers; [reubenj ...]`, which make adding new people easier.
