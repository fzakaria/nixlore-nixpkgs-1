From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmod: 2.6.2 -> 2.8.0
Date: Mon, 04 Nov 2024 02:03:29 +0000
Message-ID: <353324.rc1827125878@nixpkgs.nixlore.dev>
In-Reply-To: <353324.r2412017849@nixpkgs.nixlore.dev>
References: <353324@nixpkgs.nixlore.dev> <353324.r2412017849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353324#discussion_r1827125878
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/portmod/default.nix b/pkgs/games/portmod/default.nix
> @@ -113,13 +129,16 @@ python3Packages.buildPythonApplication rec {
> [...]
>  
>    meta = with lib; {
>      description = "mod manager for openMW based on portage";
>      homepage = "https://gitlab.com/portmod/portmod";
>      license = licenses.gpl3Only;
>      maintainers = with maintainers; [ marius851000 ];
> +    mainProgram = "portmod";
>    };

```suggestion
  meta = {
    description = "mod manager for openMW based on portage";
    homepage = "https://gitlab.com/portmod/portmod";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ marius851000 ];
    mainProgram = "portmod";
  };
```
See #208242
