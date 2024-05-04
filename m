From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gyb: 1.80 -> 1.81
Date: Sat, 04 May 2024 18:58:09 +0000
Message-ID: <307668.rc1590086333@nixpkgs.nixlore.dev>
In-Reply-To: <307668.rc1582631717@nixpkgs.nixlore.dev>
References: <307668@nixpkgs.nixlore.dev> <307668.rc1582631717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307668#discussion_r1590086333
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/gyb/default.nix b/pkgs/tools/backup/gyb/default.nix
> @@ -28,14 +27,19 @@ python3Packages.buildPythonApplication rec {
> [...]
>  
>      runHook postInstall
>    '';
>  
>    checkPhase = ''
> +    runHook preCheck
> +
> +    unset PYTHONPATH

We should move that into a subshell, to not effect other hooks.
