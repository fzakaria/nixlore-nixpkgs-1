From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.colcon-cargo: init at 0.1.3
Date: Fri, 18 Apr 2025 00:29:42 +0000
Message-ID: <397298.rc2049791074@nixpkgs.nixlore.dev>
In-Reply-To: <397298.patch.89834ea370e4@nixpkgs.nixlore.dev>
References: <397298@nixpkgs.nixlore.dev> <397298.patch.89834ea370e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397298#discussion_r2049791074
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-cargo/default.nix b/pkgs/development/python-modules/colcon-cargo/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    colcon
> +    toml
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];

There are two tests being skipped.
```console
colcon-cargo> test/test_build.py .ss 
```

This is done by
```python
@pytest.mark.skipif(
    not shutil.which('cargo'),
    reason='Rust must be installed to run this test')
```

try adding `cargo` to the `nativeCheckInputs` to see if the tests pass then.
