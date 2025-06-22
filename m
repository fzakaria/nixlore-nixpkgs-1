From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.root: add Python package for root
Date: Sun, 22 Jun 2025 09:05:44 +0000
Message-ID: <418688.c2994060503@nixpkgs.nixlore.dev>
In-Reply-To: <418688@nixpkgs.nixlore.dev>
References: <418688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418688#issuecomment-2994060503
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't find any Python packages, i.e. packages created with buildPythonPackage or buildPythonApplication, that depend on ROOT. What I find were hybrid C++/Python packages like ROOT itself, for example hepmc3. But given their hybrid nature, I didn't see any meaningful way to use this new ROOT Python package there. Or in other words: I didn't find any package that uses the ROOT Python bindings but also uses standard Python package management via pkgs.python3.withPackages, which is what this PR supports.

Thank you for the investigation! I had thought that `hepmc3` were a typical Python package when commenting.

> This is already part of this PR, as explained in the inline comments. Part of the checks is to include ROOT submodules like ROOT.Experimental or ROOT.Math, which are dynamically created submodules only if a corresponding namespace exists in C++. And one can only get a handle on C++ namespaces with PyROOT if the C++ headers (or precompiled modules) and libraries are loaded correctly. If that would not be the case, importing namespaces like ROOT.Experimental would fail with a "module not found error".

Did they cover the interface that loads the user-defind C++ program, such as `gSystem.Load()` and `gInterpreter.ProcessLine`?
