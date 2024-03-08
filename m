From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.24 -> 0.4.28
Date: Fri, 08 Mar 2024 09:15:44 +0000
Message-ID: <291705.c1985330032@nixpkgs.nixlore.dev>
In-Reply-To: <291705@nixpkgs.nixlore.dev>
References: <291705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291705#issuecomment-1985330032
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, the `jax` (CPU) derivation fails with:
```
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: jax
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1147, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 690, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 940, in exec_module
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "/nix/store/0gk3cwwvb3ss5vxn4n5s36h5nnkyx2l3-python3.11-jax-0.4.25/lib/python3.11/site-packages/jax/__init__.py", line 80, in <module>
    from jax._src.api import effects_barrier as effects_barrier
  File "/nix/store/0gk3cwwvb3ss5vxn4n5s36h5nnkyx2l3-python3.11-jax-0.4.25/lib/python3.11/site-packages/jax/_src/api.py", line 56, in <module>
    from jax._src import pjit
  File "/nix/store/0gk3cwwvb3ss5vxn4n5s36h5nnkyx2l3-python3.11-jax-0.4.25/lib/python3.11/site-packages/jax/_src/pjit.py", line 70, in <module>
    from jax._src.state import discharge as state_discharge
  File "/nix/store/0gk3cwwvb3ss5vxn4n5s36h5nnkyx2l3-python3.11-jax-0.4.25/lib/python3.11/site-packages/jax/_src/state/discharge.py", line 35, in <module>
    from jax._src.lax import lax
  File "/nix/store/0gk3cwwvb3ss5vxn4n5s36h5nnkyx2l3-python3.11-jax-0.4.25/lib/python3.11/site-packages/jax/_src/lax/lax.py", line 632, in <module>
    class Precision(xla_client.PrecisionConfig.Precision):  # type: ignore
TypeError: The type 'jaxlib.xla_extension.PrecisionConfig_Precision' prohibits subclassing!
```
