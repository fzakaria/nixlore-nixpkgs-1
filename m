From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] angr-management: init at 9.2.130
Date: Tue, 03 Dec 2024 22:09:42 +0000
Message-ID: <360310.rc1868430524@nixpkgs.nixlore.dev>
In-Reply-To: <360310.patch.61d332d984b5@nixpkgs.nixlore.dev>
References: <360310@nixpkgs.nixlore.dev> <360310.patch.61d332d984b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360310#discussion_r1868430524
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/binsync/default.nix b/pkgs/development/python-modules/binsync/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  optional-dependencies = {
> +    ghidra = [ pyside6 ];
> +    test = [
> +      flake8
> +      pytest
> +      pytest-qt
> +    ];

```suggestion
    test = [
      flake8
      pytest
      pytest-qt
    ];
```

They should go into `nativeCheckInputs` and use `pytestCheckHook`. Usually we don't need the liniting tools.
