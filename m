From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlv-app: fix aarch64 patch
Date: Sat, 02 Nov 2024 08:43:37 +0000
Message-ID: <352995.rc1826527828@nixpkgs.nixlore.dev>
In-Reply-To: <352995.patch.14b06b7b7dd5@nixpkgs.nixlore.dev>
References: <352995@nixpkgs.nixlore.dev> <352995.patch.14b06b7b7dd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352995#discussion_r1826527828
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mlv-app/default.nix b/pkgs/applications/video/mlv-app/default.nix
> @@ -18,7 +18,9 @@ mkDerivation rec {
>      sha256 = "sha256-RfZXHmWSjZBxNFwQ/bzHppsLS0LauURIdnkAzxAIBcU=";
>    };
>  
> -  patches = if stdenv.hostPlatform.isAarch64 then ./aarch64-flags.patch else null;
> +  patches = lib.optionals stdenv.hostPlatform.isAarch64 [
> +    ./aarch64-flags.patch

```suggestion
    # remove optimization flags with x86 only instruction sets
    ./aarch64-flags.patch
```
