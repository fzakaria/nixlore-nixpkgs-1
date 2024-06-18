From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.color-operations: 0.1.3 -> 0.1.4
Date: Tue, 18 Jun 2024 14:15:01 +0000
Message-ID: <320527.rc1644545954@nixpkgs.nixlore.dev>
In-Reply-To: <320527.patch.235c5134de61@nixpkgs.nixlore.dev>
References: <320527@nixpkgs.nixlore.dev> <320527.patch.235c5134de61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320527#discussion_r1644545954
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/color-operations/default.nix b/pkgs/development/python-modules/color-operations/default.nix
> @@ -1,35 +1,40 @@
> [...]
> -    rev = version;
> -    hash = "sha256-KsrgilcNK2ufPKrhtGdf8mdlFzhsHB2jHN+WDlZqabc=";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-qqOTmVYD3VfjeVJtYvDQw+cxjcTsmqTYQNL1qMX+fL4=";
>    };
>  
> -  nativeBuildInputs = [
> +  build-system = [

```suggestion
  build-system = [
    oldest-supported-numpy
```
Could you please add `oldest-supported-numpy` to `build-system`?
https://github.com/vincentsarago/color-operations/blob/d76a3464bef29e7c2ac29534f474f1f5229237d1/pyproject.toml#L1-L7
