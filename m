From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netcap: init at 0.6.11
Date: Fri, 06 Jun 2025 18:12:44 +0000
Message-ID: <414553.rc2132646740@nixpkgs.nixlore.dev>
In-Reply-To: <414553.patch.bc2d7512026c@nixpkgs.nixlore.dev>
References: <414553@nixpkgs.nixlore.dev> <414553.patch.bc2d7512026c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414553#discussion_r2132646740
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libprotoident/package.nix b/pkgs/by-name/li/libprotoident/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  meta = with lib; {
> +    description = "Network traffic classification library that requires minimal application payload";
> +    homepage = "https://github.com/LibtraceTeam/libprotoident";
> +    changelog = "https://github.com/LibtraceTeam/libprotoident/releases/tag/${finalAttrs.version}";
> +    license = licenses.lgpl3Plus;
> +    maintainers = with maintainers; [ felbinger ];
> +    platforms = platforms.unix;
> +  };

```suggestion
  meta = {
    description = "Network traffic classification library that requires minimal application payload";
    homepage = "https://github.com/LibtraceTeam/libprotoident";
    changelog = "https://github.com/LibtraceTeam/libprotoident/releases/tag/${finalAttrs.version}";
    license = lib.licenses.lgpl3Plus;
    maintainers = with lib.maintainers; [ felbinger ];
    platforms = lib.platforms.unix;
  };
```
