From: "JayRovacsek" <JayRovacsek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] python3Packages.plaso: init at 20240308
Date: Mon, 29 Apr 2024 22:16:31 +0000
Message-ID: <307751.rc1583844187@nixpkgs.nixlore.dev>
In-Reply-To: <307751.rc1583079642@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev> <307751.rc1583079642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751#discussion_r1583844187
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/acstore/default.nix b/pkgs/development/python-modules/acstore/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ pyyaml ];
> +
> +  disabled = pythonOlder "3.8";
> +

Certainly - apologies, I had assumed that buildPythonPackage without a `doCheck = false;` achieved this, can do :+1: 

A bit of guidance would be great on the first rebase instance I'm tackling; `acstore` returns an error of:
```
/build/acstore-20240407/tests/test_lib.py:21: PytestCollectionWarning: cannot collect test class 'TestAttributeContainer' because it has a __init__ constructor (from: tests/test_lib.py)
```

I assume there's a few ways to approach this - is there a preferred way in nixpkgs? My naive assumptions of common path would be (in preference order):
* remove the __init__.py within test folders
* remove the failing test (though not applicable here)
* disable tests

Assuming removal of the __init__ is suggested - is there a preferred hook or way to do this?

edit; a correction on above; the issue stems from [this part of the code](https://github.com/log2timeline/acstore/blob/15e283f0bd0d7d6ef197ca121b298dfe22ed358f/tests/test_lib.py#L32) - same questions still apply but related to the patching of the source file
