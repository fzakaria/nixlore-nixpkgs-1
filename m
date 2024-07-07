From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python_module/fastapi does not expose the CLI program
Date: Sun, 07 Jul 2024 17:23:12 +0000
Message-ID: <311161.c2212515200@nixpkgs.nixlore.dev>
In-Reply-To: <311161@nixpkgs.nixlore.dev>
References: <311161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311161#issuecomment-2212515200
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there's an issue with it:
```
~/C/N/nixpkgs > master ❯                                                                                                                                                                                                                                 192.168.1.24 |  | ❄
❯ nix shell .#python3Packages.fastapi-cli -L
Welcome to fish, the friendly interactive shell
Type help for instructions on how to use fish
❯ fastapi --help
Traceback (most recent call last):
  File "/nix/store/k8hw97yprx3fcvsr8y1dz73qdsppb8sj-python3.12-fastapi-cli-0.0.4/bin/.fastapi-wrapped", line 6, in <module>
    from fastapi_cli.cli import main
  File "/nix/store/k8hw97yprx3fcvsr8y1dz73qdsppb8sj-python3.12-fastapi-cli-0.0.4/lib/python3.12/site-packages/fastapi_cli/cli.py", line 6, in <module>
    from rich import print
ModuleNotFoundError: No module named 'rich'
~/C/N/nixpkgs > master ✘          
```
