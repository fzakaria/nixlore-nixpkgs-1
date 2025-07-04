From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/searx: use envsubst instead of sed for reading environment variables
Date: Fri, 04 Jul 2025 20:00:21 +0000
Message-ID: <419149.rc2186054938@nixpkgs.nixlore.dev>
In-Reply-To: <419149.patch.ca88da9ce3d7@nixpkgs.nixlore.dev>
References: <419149@nixpkgs.nixlore.dev> <419149.patch.ca88da9ce3d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419149#discussion_r2186054938
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
> @@ -90,12 +89,12 @@ in
> [...]
> -            server.secret_key = "@SEARX_SECRET_KEY@";
> +            server.secret_key = "''${SECRET_KEY}";
>  
>              engines = lib.singleton
>                { name = "wolframalpha";
>                  shortcut = "wa";
> -                api_key = "@WOLFRAM_API_KEY@";
> +                api_key = "''${API_KEY}";

```suggestion
                api_key = "''${WOLFRAM_API_KEY}";
```
