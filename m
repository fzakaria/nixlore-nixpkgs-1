From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Minimal: remove dependency on pkg-config + add withMinimal flag
Date: Tue, 29 Jul 2025 14:36:00 +0000
Message-ID: <417581.rc2240077789@nixpkgs.nixlore.dev>
In-Reply-To: <417581.patch.5902bcf13c25@nixpkgs.nixlore.dev>
References: <417581@nixpkgs.nixlore.dev> <417581.patch.5902bcf13c25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417581#discussion_r2240077789
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -224,25 +233,33 @@ let
>  
>    buildInputs = lib.filter (p: p != null) (
>      [
> +    ]
> +    ++ optionals (!withMinimal) [

```suggestion
    optionals (!withMinimal) [
```
that's a noop
