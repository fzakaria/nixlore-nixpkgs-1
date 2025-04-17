From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible-doctor: 2.0.4 -> 7.0.5
Date: Thu, 17 Apr 2025 19:44:11 +0000
Message-ID: <398695.rc2049544814@nixpkgs.nixlore.dev>
In-Reply-To: <398695.rc2049456342@nixpkgs.nixlore.dev>
References: <398695@nixpkgs.nixlore.dev> <398695.rc2049456342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398695#discussion_r2049544814
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dynaconf/default.nix b/pkgs/development/python-modules/dynaconf/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ ansible-core ];
> +
> +  pythonImportsCheck = [ "dynaconf" ];
> +

I think it would be as simple as

```nix
nativeCheckInputs = [
  pytestCheckHook
  pytest-mock
  radon
  flask
  /* remaining test dependencies */
];
```

and it is required for new Python packages, as far as I know.
