From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.arviz: 0.17.1 -> 0.18.0
Date: Mon, 08 Apr 2024 02:46:29 +0000
Message-ID: <301743.c2041766893@nixpkgs.nixlore.dev>
In-Reply-To: <301743@nixpkgs.nixlore.dev>
References: <301743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301743#issuecomment-2041766893
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is specific to this PR but it seems that typing_extensions is missing from the dep list even though it's present in requirements.txt;

I'm trying to use arviz in something from nixpkgs master and I'm getting
```
  File "/nix/store/drqldy2qvk7k2y5ak65fwxi20y02mpz6-python3.11-arviz-0.17.1/lib/python3.11/site-packages/arviz/__init__.py", line 33, in <module>
    from .data import *
  File "/nix/store/drqldy2qvk7k2y5ak65fwxi20y02mpz6-python3.11-arviz-0.17.1/lib/python3.11/site-packages/arviz/data/__init__.py", line 2, in <module>
    from .base import CoordSpec, DimSpec, dict_to_dataset, numpy_to_data_array
  File "/nix/store/drqldy2qvk7k2y5ak65fwxi20y02mpz6-python3.11-arviz-0.17.1/lib/python3.11/site-packages/arviz/data/base.py", line 20, in <module>
    from .. import __version__, utils
  File "/nix/store/drqldy2qvk7k2y5ak65fwxi20y02mpz6-python3.11-arviz-0.17.1/lib/python3.11/site-packages/arviz/utils.py", line 14, in <module>
    from .rcparams import rcParams
  File "/nix/store/drqldy2qvk7k2y5ak65fwxi20y02mpz6-python3.11-arviz-0.17.1/lib/python3.11/site-packages/arviz/rcparams.py", line 12, in <module>
    from typing_extensions import Literal
ModuleNotFoundError: No module named 'typing_extensions'

```
presumably it'll have the same issue after this update...
