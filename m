From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Not propagating python by default when using buildPythonApplication
Date: Fri, 27 Jun 2025 10:11:33 +0000
Message-ID: <361662.c3012469420@nixpkgs.nixlore.dev>
In-Reply-To: <361662@nixpkgs.nixlore.dev>
References: <361662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361662#issuecomment-3012469420
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the problem is:

1. The large number of derivations we have written currently require that python must be propagated when python module is added alone.
2. `buildPythonApplication` must reserve the propagation like `buildPythonPackage`, to avoid rebuilds of `toPythonApplication` and `toPythonModule`. In order to make this possible we even don't change the name of package/module after they are converted.

In order to solve the problem, we must choose to:
1. Stop propagating python for both functions. This requires a lot of treewide changes and out of tree changes?
2. Break the symmetry between two functions, adding a number of rebuilds.

Honestly I think 2 isn't the end of the world. But 1 is also fair considering that only adding the module isn't correct in any sense.

Related: https://github.com/NixOS/nixpkgs/issues/170887
