From: "juliendehos" <juliendehos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bayesian-optimization: 3.0.0 -> 3.0.1
Date: Mon, 30 Jun 2025 10:37:53 +0000
Message-ID: <421098.c3018652385@nixpkgs.nixlore.dev>
In-Reply-To: <421098@nixpkgs.nixlore.dev>
References: <421098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421098#issuecomment-3018652385
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The library cannot be imported into Python:
```
>>> from bayes_opt import BayesianOptimization
Traceback (most recent call last):
  File "<python-input-0>", line 1, in <module>
    from bayes_opt import BayesianOptimization
  File "/nix/store/wj78afk9x0zh12rvp8pbncza2dkn9xvd-python3-3.13.4-env/lib/python3.13/site-packages/bayes_opt/__init__.py", line 7, in <module>
    from bayes_opt import acquisition
  File "/nix/store/wj78afk9x0zh12rvp8pbncza2dkn9xvd-python3-3.13.4-env/lib/python3.13/site-packages/bayes_opt/acquisition.py", line 30, in <module>
    from packaging import version
ModuleNotFoundError: No module named 'packaging'
```
I sent a PR to fix the missing dependency: https://github.com/NixOS/nixpkgs/pull/421207
