From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.docstr-coverage: init at 2.3.0
Date: Mon, 12 Feb 2024 19:36:06 +0000
Message-ID: <276350.rc1486673941@nixpkgs.nixlore.dev>
In-Reply-To: <276350.patch.27c2a60502a0@nixpkgs.nixlore.dev>
References: <276350@nixpkgs.nixlore.dev> <276350.patch.27c2a60502a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276350#discussion_r1486673941
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docstr-coverage/default.nix b/pkgs/development/python-modules/docstr-coverage/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ click pyyaml tqdm ];
> +
> +  nativeCheckInputs = [ pytestCheckHook pytest-mock ];
> +
> +  # <https://github.com/HunterMcGushion/docstr_coverage/issues/135>
> +  disabledTests = [ "test_set_config_defaults_with_ignore_patterns" ];

```suggestion
  disabledTests = [
    # AssertionError: assert 'docstr_coverage' in '/build/source/tests'
    "test_set_config_defaults_with_ignore_patterns"
  ];
```
