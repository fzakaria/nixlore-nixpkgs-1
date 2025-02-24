From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dm-tree: ensure that tree._tree can be imported
Date: Mon, 24 Feb 2025 11:03:47 +0000
Message-ID: <384477.c2678083541@nixpkgs.nixlore.dev>
In-Reply-To: <384477@nixpkgs.nixlore.dev>
References: <384477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384477#issuecomment-2678083541
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this is an internal module. why is this import check relevant/necessary?

Yes you are right. I was trying to diagnose an issue that I faced packaging `bayeux-ml`:
```
  File "/nix/store/a7zpibh99w6hi5f0x17n5fl1pgcawkvb-python3.12-bayeux-ml-0.1.15/lib/python3.12/site-packages/bayeux/__init__.py", line 24, in <module>
    from bayeux import mcmc as mcmc
  File "/nix/store/a7zpibh99w6hi5f0x17n5fl1pgcawkvb-python3.12-bayeux-ml-0.1.15/lib/python3.12/site-packages/bayeux/mcmc/__init__.py", line 22, in <module>
    from bayeux._src.mcmc.tfp import HMC as HMC_TFP
  File "/nix/store/a7zpibh99w6hi5f0x17n5fl1pgcawkvb-python3.12-bayeux-ml-0.1.15/lib/python3.12/site-packages/bayeux/_src/mcmc/tfp.py", line 32, in <module>
    from bayeux._src import shared
  File "/nix/store/a7zpibh99w6hi5f0x17n5fl1pgcawkvb-python3.12-bayeux-ml-0.1.15/lib/python3.12/site-packages/bayeux/_src/shared.py", line 27, in <module>
    import oryx
  File "/nix/store/rxjjv4yzj87chav0rvwz6xqgw88b92mv-python3.12-oryx-0.2.9/lib/python3.12/site-packages/oryx/__init__.py", line 16, in <module>
    from oryx import bijectors
  File "/nix/store/rxjjv4yzj87chav0rvwz6xqgw88b92mv-python3.12-oryx-0.2.9/lib/python3.12/site-packages/oryx/bijectors/__init__.py", line 20, in <module>
    tfb = tfp.bijectors
          ^^^^^^^^^^^^^
  File "/nix/store/pdv7wim8fgzq5hfrxj5sxd43d1d72vgz-python3.12-tensorflow-probability-0.25.0/lib/python3.12/site-packages/tensorflow_probability/python/internal/lazy_loader.py", line 56, in __getattr__
    module = self._load()
             ^^^^^^^^^^^^
  File "/nix/store/pdv7wim8fgzq5hfrxj5sxd43d1d72vgz-python3.12-tensorflow-probability-0.25.0/lib/python3.12/site-packages/tensorflow_probability/python/internal/lazy_loader.py", line 43, in _load
    module = importlib.import_module(self.__name__)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/pdv7wim8fgzq5hfrxj5sxd43d1d72vgz-python3.12-tensorflow-probability-0.25.0/lib/python3.12/site-packages/tensorflow_probability/substrates/jax/__init__.py", line 42, in <module>
    from tensorflow_probability.substrates.jax import bijectors
  File "/nix/store/pdv7wim8fgzq5hfrxj5sxd43d1d72vgz-python3.12-tensorflow-probability-0.25.0/lib/python3.12/site-packages/tensorflow_probability/substrates/jax/bijectors/__init__.py", line 19, in <module>
    from tensorflow_probability.substrates.jax.bijectors.absolute_value import AbsoluteValue
  File "/nix/store/pdv7wim8fgzq5hfrxj5sxd43d1d72vgz-python3.12-tensorflow-probability-0.25.0/lib/python3.12/site-packages/tensorflow_probability/substrates/jax/bijectors/absolute_value.py", line 17, in <module>
    from tensorflow_probability.python.internal.backend.jax.compat import v2 as tf
  File "/nix/store/pdv7wim8fgzq5hfrxj5sxd43d1d72vgz-python3.12-tensorflow-probability-0.25.0/lib/python3.12/site-packages/tensorflow_probability/python/internal/backend/jax/__init__.py", line 18, in <module>
    from tensorflow_probability.python.internal.backend.jax import bitwise
  File "/nix/store/pdv7wim8fgzq5hfrxj5sxd43d1d72vgz-python3.12-tensorflow-probability-0.25.0/lib/python3.12/site-packages/tensorflow_probability/python/internal/backend/jax/bitwise.py", line 19, in <module>
    from tensorflow_probability.python.internal.backend.jax import _utils as utils
  File "/nix/store/pdv7wim8fgzq5hfrxj5sxd43d1d72vgz-python3.12-tensorflow-probability-0.25.0/lib/python3.12/site-packages/tensorflow_probability/python/internal/backend/jax/_utils.py", line 22, in <module>
    from tensorflow_probability.python.internal.backend.jax import nest
  File "/nix/store/pdv7wim8fgzq5hfrxj5sxd43d1d72vgz-python3.12-tensorflow-probability-0.25.0/lib/python3.12/site-packages/tensorflow_probability/python/internal/backend/jax/nest.py", line 30, in <module>
    import tree as dm_tree
  File "/nix/store/91plz4jywyxfld1q93i8h42cli30ny5q-python3.12-dm-tree-0.1.9/lib/python3.12/site-packages/tree/__init__.py", line 23, in <module>
    from .sequence import _is_attrs
  File "/nix/store/91plz4jywyxfld1q93i8h42cli30ny5q-python3.12-dm-tree-0.1.9/lib/python3.12/site-packages/tree/sequence.py", line 19, in <module>
    from tree import _tree
ImportError: /nix/store/91plz4jywyxfld1q93i8h42cli30ny5q-python3.12-dm-tree-0.1.9/lib/python3.12/site-packages/tree/_tree.cpython-312-x86_64-linux-gnu.so: undefined symbol: _ZNK4absl12lts_2024072211string_view5rfindEcm
```
Anyways, this can be closed.
