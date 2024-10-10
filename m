From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.txtai: 7.3.0 -> 7.4.0 plus fixes
Date: Thu, 10 Oct 2024 16:43:08 +0000
Message-ID: <347622.rc1795790008@nixpkgs.nixlore.dev>
In-Reply-To: <347622.rc1794685096@nixpkgs.nixlore.dev>
References: <347622@nixpkgs.nixlore.dev> <347622.rc1794685096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347622#discussion_r1795790008
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/txtai/default.nix b/pkgs/development/python-modules/txtai/default.nix
> @@ -176,23 +190,49 @@ buildPythonPackage {
> [...]
> -
> -  # some tests hang forever
> -  doCheck = false;
> -
> -  preCheck = ''
> -    export TRANSFORMERS_CACHE=$(mktemp -d)
> +  # The Python imports check runs huggingface-hub which needs a writable directory
> +  postInstall = ''

Here's what happens when I set this value in `postInstall`:

```sh
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: txtai
Running phase: pytestCheckPhase
```

It works.
