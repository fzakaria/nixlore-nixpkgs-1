From: "cjshearer" <cjshearer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytmdesktop: build from source
Date: Thu, 10 Apr 2025 22:47:27 +0000
Message-ID: <397639.rc2038460330@nixpkgs.nixlore.dev>
In-Reply-To: <397639.patch.9c0767c2f596@nixpkgs.nixlore.dev>
References: <397639@nixpkgs.nixlore.dev> <397639.patch.9c0767c2f596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397639#discussion_r2038460330
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/ytmdesktop/package.nix b/pkgs/by-name/yt/ytmdesktop/package.nix
> @@ -31,62 +43,123 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -
> -    runHook preUnpack
> +  nativeBuildInputs =
> +    let
> +      # the build process runs `git rev-parse --abbrev-ref HEAD`
> +      fakeGit = writeShellScriptBin "git" ''
> +        echo "v${finalAttrs.version}"
> +      '';

You could also tell the github fetcher to keep the .git folder and use actual git executable, just in-case they do anything else with git in a future build:

```nix
  src = fetchFromGitHub {
    ...
    leaveDotGit = true; # ytmdesktop sources the commit hash during a build by calling `git ...` 
  }; 
```
