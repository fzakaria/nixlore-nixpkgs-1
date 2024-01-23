From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sage: 10.0 -> 10.2
Date: Tue, 23 Jan 2024 22:59:11 +0000
Message-ID: <283322.c1907059458@nixpkgs.nixlore.dev>
In-Reply-To: <283322@nixpkgs.nixlore.dev>
References: <283322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283322#issuecomment-1907059458
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Docbuilding failure:

```
[tutorial ] Extension error:
[tutorial ] Notebook execution failed (exception: [Errno 2] No such file or directory: '/nix/store/1dv5m71dgl6n8dxd7riqjz094vqmyws8-python3-3.11.7/bin/sage')
```

`sagelib` installs a Jupyter kernel definition at `share/jupyter/kernels/sagemath/kernel.json` and [it points to the wrong Python environment](https://github.com/sagemath/sage/blob/3dd953c3aa6b5143071b6c39208199cf128c8080/src/sage/repl/ipython_kernel/install.py#L161). We do have our own kernel definition, so ideally Sage would just not install this. It shouldn't matter because we set `JUPYTER_PATH` in relevant places, but `sage --docbuild` unsets it; we had a workaround for it, but recent Sage changes bypass it.

There is also a weird pplpy test failure because exception messages don't get printed, but only on x86_64-darwin.
