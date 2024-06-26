From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `torch.compile` fails because it does not find `ldconfig -p`
Date: Wed, 26 Jun 2024 23:19:24 +0000
Message-ID: <320854.c2192775054@nixpkgs.nixlore.dev>
In-Reply-To: <320854@nixpkgs.nixlore.dev>
References: <320854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320854#issuecomment-2192775054
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  ImportError: cannot import name 'get_cuda_version_key' from 'triton.common.backend' (/nix/store/r42c89mj865p7vjb62jnknxi9bsqlr47-python3-3.11.9-env/lib/python3.11/site-packages/triton/common/backend.py)

Maybe our torch and triton had diverged? We may be relaxing version constraints sometimes and we may not have included integration tests for `torch.compile` because we've so far been just relying on the upstream's test suite. Speaking of which, @meditans, do you think you could package your reproducers into `passthru.tests` for our `torch`? Even if they require cuda (it's desirable to also have cpu-only tests because ofborg builds them, but it's ok to start small) you can experiment with:

https://github.com/NixOS/nixpkgs/blob/efcebae492d3960302adced78507e7d106277991/pkgs/development/python-modules/torch/gpu-checks.nix#L16-L26

https://github.com/NixOS/nixpkgs/blob/efcebae492d3960302adced78507e7d106277991/pkgs/development/python-modules/pynvml/default.nix#L55-L60
