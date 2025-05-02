From: "cromachina" <cromachina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: poetry: Cannot use tkinter in a poetry environment
Date: Fri, 02 May 2025 14:56:26 +0000
Message-ID: <403518.c2847407572@nixpkgs.nixlore.dev>
In-Reply-To: <403518@nixpkgs.nixlore.dev>
References: <403518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403518#issuecomment-2847407572
X-GitHub-Login: cromachina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I figured out what the poison is. When the virtual environment for a project is created with `poetry install` the symbolic link is written to the poetry venv to the first python found by poetry in the current enclosing environment, so because I had `python313` installed in my system packages, that was the first to get found (and then it stays like that permanently in the venv).

- I deleted my poetry venv `poetry env remove ...` then exited the nix shell.
- I specified `python313Full` in my nix shell file, and reentered it as a pure shell `nix-shell --pure`
- I then installed the poetry venv again `poetry install`
- I exited the shell and entered impure (so I can have my X11 auth display file) `nix-shell`
- Then I can run `poetry run python -m tkinter` and it works as expected.

Inspecting the symbolic link in `~/.cache/pypoetry/virtualenvs/<my-project>/bin/python` shows it now pointing to the store location of `python313Full`.

This "fixes" it, but it's a hell of a side effect and I couldn't tell you what the fool proof solution would be.
