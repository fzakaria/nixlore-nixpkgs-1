From: "MatrixManAtYrService" <MatrixManAtYrService@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pre-commit leaking dependencies in PATH and PYTHONPATH
Date: Mon, 03 Mar 2025 00:27:45 +0000
Message-ID: <369860.c2692999201@nixpkgs.nixlore.dev>
In-Reply-To: <369860@nixpkgs.nixlore.dev>
References: <369860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369860#issuecomment-2692999201
X-GitHub-Login: MatrixManAtYrService
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My impression is that nixpkgs way of thinking about python code as either an application--in which case only the executable part is placed on the PATH--or like a library, in which case significantly more of the package is exposed via env vars so that it can be referenced by python code in the devshell.

The challenge with pre-commit is that it's like an application when you run it from the CLI, but it assumes that it's available like a library for its built-in hooks.  So if you fix it in one mode, you break it in the other. That's why https://github.com/NixOS/nixpkgs/pull/306444 reverted https://github.com/NixOS/nixpkgs/pull/235123. It restored like-a-library mode at the expense of like-an-application mode.

In general I think the path forward is to treat it like an application (to avoid polluting PYTHONPATH), but to patch it so that its internal hooks are not treated like a special case, but are instead afforded the same degree of isolation and environment prep that pre-commit provides to any other hook.  That way pre-commit can explicitly expose its internals to only thse hooks (the alternative being that nix exposes its internals to everything in the same devshell, thereby masking other things).

I am not sure when I'll have time to try this, but I think it has a better shot of staying put the second time around because https://github.com/NixOS/nixpkgs/pull/306444 added tests which will prevent the shift from library-mode to app-mode from breaking the meta hooks the second time around.
