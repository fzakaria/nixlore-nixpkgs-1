From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Wed, 24 Jan 2024 12:35:54 +0000
Message-ID: <275195.rc1464851912@nixpkgs.nixlore.dev>
In-Reply-To: <275195.rc1463038620@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev> <275195.rc1463038620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#discussion_r1464851912
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchrl/default.nix b/pkgs/development/python-modules/torchrl/default.nix
> @@ -0,0 +1,157 @@
> [...]
> +    # TypeError: _FlakyPlugin._make_test_flaky() got an unexpected keyword argument 'reruns'
> +    "test_parallel_env_transform_consistency"
> +
> +    # mujoco.FatalError: an OpenGL platform library has not been loaded into this process, this most likely means that a valid OpenGL context has not been created before mjr_makeContext was called
> +    "test_vecenvs_env"
> +
> +    # ValueError: Can't write images with one color channel.
> +    "test_log_video"

```nix
    # TypeError: _FlakyPlugin._make_test_flaky() got an unexpected keyword argument 'reruns'
    "test_parallel_env_transform_consistency"
```
This error was due to the inclusion of `flaky` instead of `pytest-rerunfailures`.
