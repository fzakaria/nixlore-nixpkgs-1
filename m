From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-local: init at 0.18.2
Date: Thu, 04 Jul 2024 00:27:53 +0000
Message-ID: <323981.rc1664936334@nixpkgs.nixlore.dev>
In-Reply-To: <323981.r2157689311@nixpkgs.nixlore.dev>
References: <323981@nixpkgs.nixlore.dev> <323981.r2157689311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323981#discussion_r1664936334
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/terraform-local/default.nix b/pkgs/development/python-modules/terraform-local/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  pname = "terraform_local";
> +  version = "0.18.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-8opiMd6ZxgWRJIDa0vhZJh5bmsO/CaHgGJ4sdEdxZLc=";
> +  };
> +

```suggestion
  build-system = [ setuptools ];
```
Could you add `setuptools` to `build-system` to avoid a legacy build?

> When unset, the legacy setuptools hooks are used for backwards compatibility.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
