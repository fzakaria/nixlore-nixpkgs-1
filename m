From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fx-cast-bridge: disable on aarch64-linux
Date: Wed, 13 Nov 2024 19:59:15 +0000
Message-ID: <355626.rc1841084241@nixpkgs.nixlore.dev>
In-Reply-To: <355626.patch.e1e70bdd0bb2@nixpkgs.nixlore.dev>
References: <355626@nixpkgs.nixlore.dev> <355626.patch.e1e70bdd0bb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355626#discussion_r1841084241
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fx/fx-cast-bridge/package.nix b/pkgs/by-name/fx/fx-cast-bridge/package.nix
> @@ -48,11 +56,17 @@ buildNpmPackage rec {
> [...]
> +  meta = {
>      description = "Implementation of the Chrome Sender API (Chromecast) within Firefox";
>      homepage = "https://hensm.github.io/fx_cast/";
> -    license = licenses.mit;
> -    maintainers = [ ];
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ bot-wxt1221 ];
> +    platform = [

```suggestion
    platforms = [
```
