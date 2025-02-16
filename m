From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mydumper: ignore pre-release versions when auto updating
Date: Sun, 16 Feb 2025 14:50:19 +0000
Message-ID: <377338.rc1957344368@nixpkgs.nixlore.dev>
In-Reply-To: <377338.patch.a88f645c5eea@nixpkgs.nixlore.dev>
References: <377338@nixpkgs.nixlore.dev> <377338.patch.a88f645c5eea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377338#discussion_r1957344368
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/mydumper/package.nix b/pkgs/by-name/my/mydumper/package.nix
> @@ -102,7 +102,14 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  passthru.updateScript = nix-update-script { };
> +  passthru.updateScript = nix-update-script {
> +    # even patch numbers are pre-releases
> +    # see https://github.com/mydumper/mydumper/tree/afe0eb9317f1e9cdde45f7b0e463029912c6c981?tab=readme-ov-file#versioning
> +    extraArgs = [
> +      "--version-regex"
> +      "v(\\d+\\.\\d+\\.[13579]-\\d+)"

Could be multi-digit patch number as well, right? At least in theory.

```suggestion
      "v(\\d+\\.\\d+\\.\\d*[13579]-\\d+)"
```
