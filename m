From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-hcl2: init at 4.3.4
Date: Tue, 02 Jul 2024 10:27:14 +0000
Message-ID: <323978.rc1662276060@nixpkgs.nixlore.dev>
In-Reply-To: <323978.patch.e82f378f009f@nixpkgs.nixlore.dev>
References: <323978@nixpkgs.nixlore.dev> <323978.patch.e82f378f009f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323978#discussion_r1662276060
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-hcl2/default.nix b/pkgs/development/python-modules/python-hcl2/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-7xubrQGLz8H+J5IESXQpnlWRRf6W48opjB5elQDI3mY=";
> +  };
> +
> +  disabled = pythonOlder "3.7";
> +
> +  build-system = [ setuptools_scm ];

```suggestion
  build-system = [
    setuptools
    setuptools-scm
  ];
```
Could you add `setuptools` explicitly?
Also, we adopt `-` instead of `_` in nixpkgs, so `setuptools_scm` should be `setuptools-scm`.
