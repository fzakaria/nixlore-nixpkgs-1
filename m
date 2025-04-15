From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.mpi4py: disable failing tests with mpich
Date: Tue, 15 Apr 2025 17:28:32 +0000
Message-ID: <398920.c2806962475@nixpkgs.nixlore.dev>
In-Reply-To: <398920@nixpkgs.nixlore.dev>
References: <398920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398920#issuecomment-2806962475
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not agree with the comment.
since setting MPI4PY_RC_RECV_MPROBE=0 do not bypass the test,
this comment leave a wrong direction for others who are interested to solve the failing test.

as a contrast add 
```
preCheck = ''
export PYTHONPATH=$PWD/test:$PYTHONPATH
'';
```
bypass the failing test  "test/test_util_pool.py".

I am okay with leave no comment for failing test.
