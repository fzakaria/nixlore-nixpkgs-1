From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] headphones-toolbox: 0.0.5 -> 0.0.7
Date: Sat, 19 Apr 2025 15:35:04 +0000
Message-ID: <393404.rc2051509367@nixpkgs.nixlore.dev>
In-Reply-To: <393404.patch.2b4de530888b@nixpkgs.nixlore.dev>
References: <393404@nixpkgs.nixlore.dev> <393404.patch.2b4de530888b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393404#discussion_r2051509367
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headphones-toolbox/package.nix b/pkgs/by-name/he/headphones-toolbox/package.nix
> @@ -1,51 +1,77 @@
> [...]
> -  meta = with lib; {
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
>      description = "UI for configuring Ploopy Headphones";
> -    homepage = "https://github.com/ploopyco/headphones-toolbox/";
> -    maintainers = with maintainers; [
> +    homepage = "https://github.com/ploopyco/${meta.mainProgram}/";

```suggestion
    homepage = "https://github.com/ploopyco/headphones-toolbox/";
```
Please avoid interpolating with `meta.mainProgram` and `pname`, the first makes the derivation hash depend on `meta` which it shuold not and the latter is prone to break the override interface
