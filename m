From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xash3d-fwgs: init at 0-unstable-2026-02-25
Date: Sat, 01 Mar 2025 19:44:33 +0000
Message-ID: <384728.rc1976480709@nixpkgs.nixlore.dev>
In-Reply-To: <384728.r2652568000@nixpkgs.nixlore.dev>
References: <384728@nixpkgs.nixlore.dev> <384728.r2652568000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384728#discussion_r1976480709
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xash-dedicated/package.nix b/pkgs/by-name/xa/xash-dedicated/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +        } : "$out/lib"
> +    ''
> +    + lib.optionalString buildXashSdk ''
> +      mkdir -p $out/opt
> +      cp -TR ${xash-sdk}/valve $out/opt/valve
> +    '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
remove with lib; as it increases eval times
