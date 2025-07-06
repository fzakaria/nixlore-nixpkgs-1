From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] prrte/pmix: major updates
Date: Sun, 06 Jul 2025 07:28:41 +0000
Message-ID: <411370.c3041087257@nixpkgs.nixlore.dev>
In-Reply-To: <411370@nixpkgs.nixlore.dev>
References: <411370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411370#issuecomment-3041087257
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However I tried it and still got many failures - just like before. I still pushed this change for you and others to see what I tried.

Sorry, the fix should be 
```
env.MPI4PY_TEST_SPAWN = if mpi.pname == "openmpi" then 0 else 1;
```
bool false will not be passed to build environment.
