From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Wed, 24 Jan 2024 15:52:19 +0000
Message-ID: <275195.rc1465139577@nixpkgs.nixlore.dev>
In-Reply-To: <275195.rc1463038620@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev> <275195.rc1463038620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#discussion_r1465139577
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

> happy to swap flaky for rerunfailures if that helps

The torchrl tests actually expect the `pytest-rerunfailures` plugin which provides `@pytest.mark.flaky`.
At first, I thought that the dependency was `flaky` (which also exposes a `@pytest.mark.flaky`, but a different one). This was wrong and causing the test to error.
Including the correct dependency made it work.



> next release in 1w

Cool ! We will then be able to remove the `fetchpatch` statements. For now, it will do ;)

> Do not hesitate to reach out privately to let me know how I can help with this!

Thank you so much for your help !
