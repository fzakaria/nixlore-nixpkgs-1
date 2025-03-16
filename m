From: "iwanb" <iwanb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: python3Packages.typeguard
Date: Sun, 16 Mar 2025 18:38:22 +0000
Message-ID: <384704.c2727585112@nixpkgs.nixlore.dev>
In-Reply-To: <384704@nixpkgs.nixlore.dev>
References: <384704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384704#issuecomment-2727585112
X-GitHub-Login: iwanb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked a bit into this one. The problem is caused by the check/test phase writing out bytecode files.

I narrowed it down to this test which runs Python in optimized mode, which triggers the writing of `.opt-2.pyc` bytecode files with the current date: https://github.com/agronholm/typeguard/blob/ca512c28132999da514f31b5e93ed2f294ca8f77/tests/test_typechecked.py#L641

I'm not sure why the SOURCE_DATE_EPOCH is not respected, maybe it's not set when running tests?

Adding this solves the problem (I'll create a PR):
```
  preCheck = "export PYTHONDONTWRITEBYTECODE=1";
```

Maybe this could be something that should be done generally during the python check phase?
