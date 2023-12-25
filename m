From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gamemode: 1.7 -> 1.8.1
Date: Mon, 25 Dec 2023 09:35:34 +0000
Message-ID: <272943.rc1436035626@nixpkgs.nixlore.dev>
In-Reply-To: <272943.patch.30a6b77c41d3@nixpkgs.nixlore.dev>
References: <272943@nixpkgs.nixlore.dev> <272943.patch.30a6b77c41d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272943#discussion_r1436035626
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/gamemode/default.nix b/pkgs/tools/games/gamemode/default.nix
> @@ -1,45 +1,37 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "FeralInteractive";
> -    repo = pname;
> -    rev = version;
> -    sha256 = "sha256-DIFcmWFkoZOklo1keYcCl6n2GJgzWKC8usHFcJmfarU=";
> +    repo = "gamemode";
> +    rev = "refs/tags/${finalAttrs.version}";

Is there any reason not to use references and simplify these?
```suggestion
    repo = finalAttrs.pname;
    rev = finalAttrs.version;
```
