From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etebase-server: use buildPythonApplication, default to withLdap = false
Date: Mon, 15 Jul 2024 10:11:45 +0000
Message-ID: <326398.c2228148672@nixpkgs.nixlore.dev>
In-Reply-To: <326398@nixpkgs.nixlore.dev>
References: <326398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326398#issuecomment-2228148672
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree with that. As it's an application it probably shouldn't be a python module as well, [...]

The `etebase-server` NixOS module currently relies on the python module. If it could be refactored to work without it I would be happy removing the python module altogether.

It's been a while since I initially added the package & NixOS module, but I remember some issues why I couldn't get it working without the python module. The NixOS module invokes `etebase-server` via `uvicorn`, so that's a bit special.

I didn't know about `toPythonModule` yet. With that, migrating to `pkgs/by-name` seems to be the best option to streamline the package either way.
