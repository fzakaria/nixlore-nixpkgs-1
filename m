From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.charliermarsh.ruff: replace the bundled ruff binary
Date: Tue, 25 Feb 2025 08:11:32 +0000
Message-ID: <384869.c2681053805@nixpkgs.nixlore.dev>
In-Reply-To: <384869@nixpkgs.nixlore.dev>
References: <384869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384869#issuecomment-2681053805
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The behavior can be configured. The logic is defined here: https://github.com/astral-sh/ruff-vscode/blob/9da8dc269fa836653d51a8d8ad73f823c3238d20/src/common/server.ts#L86-L100

> 1. If the 'path' setting is set, check each path in order. The first valid
>    path is returned.
> 2. If the 'importStrategy' setting is 'useBundled', return the bundled
>    executable path.
> 3. Execute a Python script that tries to locate the binary. This uses either
>    the user-provided interpreter or the interpreter provided by the Python
>    extension.
> 4. If the Python script doesn't return a path, check the global environment
>    which checks the PATH environment variable.
> 5. If all else fails, return the bundled executable path.

So by default (`importStrategy=fromEnvironment`) it would prefer the environment version over the bundled one.

There is an additional check before the first one, if the workspace is untrusted. In this case it will always use the bundled version or fail otherwise.

So replacing the broken binary with a working symlink should be the correct solution, to match the upstream experience.
