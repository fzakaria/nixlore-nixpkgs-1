From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ols: nightly-2023-11-04 -> nightly-2024-02-09
Date: Sun, 11 Feb 2024 14:57:48 +0000
Message-ID: <287577.rc1485610278@nixpkgs.nixlore.dev>
In-Reply-To: <287577.patch.3b6ecfeda950@nixpkgs.nixlore.dev>
References: <287577@nixpkgs.nixlore.dev> <287577.patch.3b6ecfeda950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287577#discussion_r1485610278
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ols/default.nix b/pkgs/development/tools/ols/default.nix
> @@ -35,17 +35,17 @@ stdenv.mkDerivation {
>      runHook preInstall
>  
>      mkdir -p $out/bin
> -    cp ols $out/bin
> +    install -Dm755 ols -o $out/bin/

```suggestion
    install -Dm755 ols -t $out/bin/
```
