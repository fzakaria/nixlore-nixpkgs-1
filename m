From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] customtkinter: build from source
Date: Sat, 10 Aug 2024 21:56:24 +0000
Message-ID: <333720.rc1712756771@nixpkgs.nixlore.dev>
In-Reply-To: <333720.rc1712739524@nixpkgs.nixlore.dev>
References: <333720@nixpkgs.nixlore.dev> <333720.rc1712739524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333720#discussion_r1712756771
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/customtkinter/default.nix b/pkgs/development/python-modules/customtkinter/default.nix
> @@ -17,20 +18,24 @@ buildPythonPackage {
> [...]
> +
> +  propagatedBuildInputs = [
> +    darkdetect
> +    packaging
> +    typing-extensions
>    ];
> -  buildInputs = [ tkinter ];
> -  propagatedBuildInputs = [ darkdetect ];

Hey, could I get a bit of helping hand with the tests, part? I'm not exactly sure how to proceed forward because of this error

```console
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Running phase: pytestCheckPhase
Executing pytestCheckPhase
============================= test session starts ==============================
platform darwin -- Python 3.11.9, pytest-8.2.2, pluggy-1.5.0
rootdir: /private/tmp/nix-build-python3.11-customtkinter-5.2.2.drv-0/source
configfile: pyproject.toml
collecting ... /nix/store/9aq6ppc6rdxhimwpqbhz0xicpq0k54cg-pytest-check-hook/nix-support/setup-hook: line 53: 84246 Trace/BPT trap: 5       /nix/store/23igamxv27fkjrnmx1lpwhqbhnacv6j3-python3-3.11.9/bin/python3.11 -m pytest
/nix/store/28j5bkydq5fpiy2pllanssqdnk65an0z-stdenv-darwin/setup: line 1665: pop_var_context: head of shell_variables not a function context
```
