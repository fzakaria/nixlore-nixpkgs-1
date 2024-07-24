From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] errands: add update script
Date: Wed, 24 Jul 2024 23:38:44 +0000
Message-ID: <328490.rc1690590622@nixpkgs.nixlore.dev>
In-Reply-To: <328490.patch.1c69d6e60d26@nixpkgs.nixlore.dev>
References: <328490@nixpkgs.nixlore.dev> <328490.patch.1c69d6e60d26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328490#discussion_r1690590622
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/er/errands/package.nix b/pkgs/by-name/er/errands/package.nix
> @@ -59,6 +60,10 @@ python3Packages.buildPythonApplication rec {
>      makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
>    '';
>  
> +  passthru = {
> +    updateScript = gitUpdater { rev-prefix = "v"; };

Have you tested this? this does not match the fetchFromGitHub rev

```suggestion
    updateScript = gitUpdater { rev-prefix = ""; };
```
