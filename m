From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.orbax-checkpoint: init at 0.5.3
Date: Mon, 01 Apr 2024 09:56:25 +0000
Message-ID: <266467.rc1546173986@nixpkgs.nixlore.dev>
In-Reply-To: <266467.patch.ca76d94d6b46@nixpkgs.nixlore.dev>
References: <266467@nixpkgs.nixlore.dev> <266467.patch.ca76d94d6b46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266467#discussion_r1546173986
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flax/default.nix b/pkgs/development/python-modules/flax/default.nix
> @@ -21,7 +22,7 @@
>  , tensorflow
>  }:
>  
> -buildPythonPackage rec {
> +let flax = buildPythonPackage rec {
>    pname = "flax";
>    version = "0.7.5";

Version 0.7.5 of flax fails to build because `jax.config.define_*_state` was removed in jax 0.4.25.
```shell
nix build .#python311Packages.flax
```
```text
error: builder for '/nix/store/w04njz8gwd8q2qa2giwlfg7yicb8jjhi-python3.11-flax-0.7.5.drv' failed with exit code 1;
       last 10 log lines:
       >   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
       >   File "/nix/store/f03b4mz4vmnl70awzsj84ywpdb37ksls-python3.11-flax-0.7.5/lib/python3.11/site-packages/flax/__init__.py", line 19, in <module>
       >     from .configurations import (
       >   File "/nix/store/f03b4mz4vmnl70awzsj84ywpdb37ksls-python3.11-flax-0.7.5/lib/python3.11/site-packages/flax/configurations.py", line 93, in <module>
       >     flax_filter_frames = define_bool_state(
       >                          ^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/f03b4mz4vmnl70awzsj84ywpdb37ksls-python3.11-flax-0.7.5/lib/python3.11/site-packages/flax/configurations.py", line 42, in define_bool_state
       >     return jax_config.define_bool_state('flax_' + name, default, help)
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > AttributeError: 'Config' object has no attribute 'define_bool_state'
       For full logs, run 'nix-store -l /nix/store/w04njz8gwd8q2qa2giwlfg7yicb8jjhi-python3.11-flax-0.7.5.drv'.
```
Bumping to the latest version [0.8.2](https://github.com/google/flax/releases/tag/v0.8.2) fixes the issue (it was fixed in [0.8.0](https://github.com/google/flax/releases/tag/v0.8.0)).
