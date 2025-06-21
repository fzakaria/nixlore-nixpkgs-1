From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.root: add Python package for root
Date: Sat, 21 Jun 2025 22:47:42 +0000
Message-ID: <418688.c2993804559@nixpkgs.nixlore.dev>
In-Reply-To: <418688@nixpkgs.nixlore.dev>
References: <418688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418688#issuecomment-2993804559
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @ShamrockLee, thanks for your messages and get well soon!

> How about converting the dependent Python packages to use python3Packages.root?

You have maybe a more concrete suggestion? I didn't find any Python packages, i.e. packages created with `buildPythonPackage` or `buildPythonApplication`, that depend on ROOT. What I find were hybrid C++/Python packages like ROOT itself, for example `hepmc3`. But given their hybrid nature, I didn't see any meaningful way to use this new ROOT Python package there. Or in other words: I didn't find any package that uses the ROOT Python bindings but also uses standard Python package management via `pkgs.python3.withPackages`, which is what this PR supports.

> Adding package tests for C++ source/so loading would also be great.

This is already part of this PR, as explained in the inline comments. Part of the checks is to include ROOT submodules like `ROOT.Experimental` or `ROOT.Math`, which are dynamically created submodules *only* if a corresponding namespace exists in C++. And one can only get a handle on C++ namespaces with PyROOT if the C++ headers (or precompiled modules) and libraries are loaded correctly. If that would not be the case, importing namespaces like `ROOT.Experimental` would fail with a "module not found error".
