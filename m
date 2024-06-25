From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] drawpile: 2.1.20 -> 2.2.1, cleanup
Date: Tue, 25 Jun 2024 22:45:41 +0000
Message-ID: <306734.rc1653660720@nixpkgs.nixlore.dev>
In-Reply-To: <306734.patch.38d8cfea7e4c@nixpkgs.nixlore.dev>
References: <306734@nixpkgs.nixlore.dev> <306734.patch.38d8cfea7e4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306734#discussion_r1653660720
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/drawpile/default.nix b/pkgs/applications/graphics/drawpile/default.nix
> @@ -57,54 +60,59 @@ let
> [...]
>      karchive
> +    qtwebsockets
>    ]
> -  ++ optionals buildClient      clientDeps
> -  ++ optionals buildServer      serverDeps
> -  ++ optionals enableKisTablet  kisDeps;
> +  ++ lib.optionals buildClient      clientDeps
> +  ++ lib.optionals buildServer      serverDeps;

```suggestion
  ++ lib.optionals buildClient clientDeps
  ++ lib.optionals buildServer serverDeps;
```
