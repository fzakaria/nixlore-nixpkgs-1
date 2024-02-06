From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.openai-triton: remove ptxas --version call when built without cuda support
Date: Tue, 06 Feb 2024 18:48:12 +0000
Message-ID: <286763.rc1480395998@nixpkgs.nixlore.dev>
In-Reply-To: <286763.rc1480178321@nixpkgs.nixlore.dev>
References: <286763@nixpkgs.nixlore.dev> <286763.rc1480178321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286763#discussion_r1480395998
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/0001-ptxas-disable-version-key-for-non-cuda-targets.patch b/pkgs/development/python-modules/openai-triton/0001-ptxas-disable-version-key-for-non-cuda-targets.patch

Adding `setuptools` to pythonpath I do reproduce your error:

```
import-triton>   File "/nix/store/vm719qizzx6m0q1k9y61qw9xx2rj136p-python3-3.11.7-env/lib/python3.11/site-packages/triton/common/backend.py", line 119, in path_to_ptxas
import-triton>     raise RuntimeError("Cannot find ptxas")
import-triton> RuntimeError: Cannot find ptxas
```
