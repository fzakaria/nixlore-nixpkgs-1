From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ryd-client: init at 0.0.6
Date: Thu, 04 Jul 2024 05:40:31 +0000
Message-ID: <322094.rc1665150681@nixpkgs.nixlore.dev>
In-Reply-To: <322094.patch.a0eaad753169@nixpkgs.nixlore.dev>
References: <322094@nixpkgs.nixlore.dev> <322094.patch.a0eaad753169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322094#discussion_r1665150681
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ryd-client/default.nix b/pkgs/development/python-modules/ryd-client/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-PxrVdVw+dAkF8WWzYyg2/B5CFurNPA5XRNtH9uu/SiY=";
> +  };
> +
> +  build-system = [ setuptools ];
> +  dependencies = [ requests ];
> +

```suggestion
  # no tests
  doCheck = false;
  
  pythonImportsCheck = [ "ryd-client" ];
```
> - Make sure the tests are enabled using for example [pytestCheckHook](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pytestcheckhook) and, in the case of libraries, are passing for all interpreters. If certain tests fail they can be disabled individually. Try to avoid disabling the tests altogether. In any case, when you disable tests, leave a comment explaining why.
> - pythonImportsCheck is set. This is still a good smoke test even if pytestCheckHook is set.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines
