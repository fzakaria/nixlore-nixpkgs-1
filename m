From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python312Packages.pip-chill: init at 1.0.3
Date: Wed, 10 Jul 2024 15:16:52 +0000
Message-ID: <325625.rc1672496972@nixpkgs.nixlore.dev>
In-Reply-To: <325625@nixpkgs.nixlore.dev>
References: <325625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325625#discussion_r1672496972
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pip-chill/default.nix b/pkgs/development/python-modules/pip-chill/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    hash = "sha256-oWq3UWBL5nsCBUkaElashZKvm7pN3StJNubgU++8YFs=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ pip ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];

```suggestion
  dependencies = lib.optionals (pythonAtLeast "3.12") [ setuptools ];

  nativeCheckInputs = [
    pip
    pytestCheckHook
  ];
```
https://github.com/rbanffy/pip-chill/blob/022dcf2a8e209b0d38bf1c5d4c31553b3c69bc90/setup.py#L12-L16
