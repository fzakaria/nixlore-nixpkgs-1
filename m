From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.simple-term-menu: init at 1.6.4
Date: Thu, 28 Dec 2023 05:27:09 +0000
Message-ID: <274960.rc1437396662@nixpkgs.nixlore.dev>
In-Reply-To: <274960.patch.50e01aa1cce2@nixpkgs.nixlore.dev>
References: <274960@nixpkgs.nixlore.dev> <274960.patch.50e01aa1cce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274960#discussion_r1437396662
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simple-term-menu/default.nix b/pkgs/development/python-modules/simple-term-menu/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  nativeBuildInputs = [ setuptools ];
> +
> +  disabled = pythonOlder "3.4";
> +
> +  pname = "simple-term-menu";
> +  version = "1.6.4";
> +
> +  src = fetchPypi {

```
  pname = ...;
  version = ...;
  pyproject = ...;
  disabled = ...;

  src = ...;

  nativeBuildInputs = ...;
  ...
```
In practice, the order does not affect the packaging itself, but it is preferable to do it like other packages to make code review and maintenance easier.
