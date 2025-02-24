From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.llama-cpp-python: enable parallel building
Date: Mon, 24 Feb 2025 01:27:21 +0000
Message-ID: <384598.c2677261630@nixpkgs.nixlore.dev>
In-Reply-To: <384598@nixpkgs.nixlore.dev>
References: <384598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384598#issuecomment-2677261630
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UPD: ignore the above failure; it is indeed an issue with my x86_64-linux builder. :(

Yeah, sorry, this may be an issue with my builder (which is a Rosetta linux builder running on Darwin). I will investigate. But for the record, I'm getting

```
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: llama_cpp
/nix/store/9jrp2csga3zhr2n88hfgw7g7bsjxpfxi-python-imports-check-hook.sh/nix-support/setup-hook: line 6:   895 Illegal instruction     (core dumped) ( cd "$pythonImportsCheckOutput" && /nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/bin/python3.12 -c 'import sys; import importlib; lis
t(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))' ${pythonImportsCheck[*]} )

```
