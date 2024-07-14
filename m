From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: support aquacell component
Date: Sun, 14 Jul 2024 21:45:56 +0000
Message-ID: <327185.rc1677210252@nixpkgs.nixlore.dev>
In-Reply-To: <327185.patch.a5c95926e244@nixpkgs.nixlore.dev>
References: <327185@nixpkgs.nixlore.dev> <327185.patch.a5c95926e244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327185#discussion_r1677210252
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/attr/default.nix b/pkgs/development/python-modules/attr/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  pythonImportsCheck = [
> +    "dry_attr"
> +    "attr"
> +  ];

```
  checkPhase = ''
    runHook preCheck
    ${python.interpreter} -c "import dry_attr; dry_attr.test()"
    runHook postCheck
  '';
```

from tox.ini.
