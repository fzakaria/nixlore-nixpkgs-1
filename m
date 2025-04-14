From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Package.mpi4py: align with upstream checkPhase
Date: Mon, 14 Apr 2025 11:48:07 +0000
Message-ID: <398388.c2801447272@nixpkgs.nixlore.dev>
In-Reply-To: <398388@nixpkgs.nixlore.dev>
References: <398388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398388#issuecomment-2801447272
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> TBH, I don't understand how this comment helps:

you can bypass the annoying error/warning 
```
[hwloc/linux] failed to find sysfs cpu topology directory, aborting linux discovery. 
tcp_iface.c:893  UCX  ERROR scandir(/sys/class/net) failed: No such file or directory 
```
running mpi program in sandbox.
However, running pytest with pytestCheckHook does not start with mpiexec, you will still see these errors.
settting
```
checkPhase = "mpiexec -n 1 python -m pytest"
```
avoide these errors. (Since these error does fail the test, setting mpiexec before pytest is not realy needed)

> I'm not sure I understand what do you suggest here exactly - what will happen if I'll do that? What would it prove?

`pytest test/test_util_pool.py` will throw module not found error while `python test/test_util_pool.py` succeeded.
BTW, you can amend this failure by setting PYTHONPATH=$PWD/test:$PYTHONPATH
This prove pytestCheckHook is not fully compatible with unittest examples.


> Then why don't we experience this issue with openmpi?

I dont know, it may differ when mpi4py handle openmpi/mpich


> And with which mpi implementation?

Using openmpi
