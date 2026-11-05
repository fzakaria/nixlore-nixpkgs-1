From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New feature: datasette.withPlugins
Date: Thu, 05 Nov 2026 14:43:02 +0000
Message-ID: <415037.c6660843940@nixpkgs.nixlore.dev>
In-Reply-To: <415037@nixpkgs.nixlore.dev>
References: <415037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415037#issuecomment-6660843940
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having something like this would be nice; yesterday I make a service using datasette with the <https://github.com/simonw/datasette-auth-passwords> plugin and it wasn't immediately obvious whether I'd be best off adding the plugin to the `dependencies` of `datasette` via `overridePythonAttrs` (because the plugin already depends on datasette this ended up with 2 conflicting copies of `datasette` in the closure`, or if I should reverse that and patch the plugin to include an additional `console_scripts` entrypoint for `datasette`. Ultimately went with the former and just pieced together `PYTHONPATH` to avoid the dual package issue.

Anyway, having a blessed `withPlugins` pattern would be appreciated.
