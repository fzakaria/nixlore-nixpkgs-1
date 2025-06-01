From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixpkgs-manual: enable Markdown formatting with Prettier (using markdown lists)
Date: Sun, 01 Jun 2025 06:49:22 +0000
Message-ID: <406256.c2926684576@nixpkgs.nixlore.dev>
In-Reply-To: <406256@nixpkgs.nixlore.dev>
References: <406256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406256#issuecomment-2926684576
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Of course, why wouldn't the check be part of the build itself such that it would fail with a suggestion to run `nix-shell doc --run prettier`?

I think that would be bad DX. You'd have to make sure your code is formatted correctly, before you're able to test it. Especially for `devmode`, I think that would be bad.

We already have `treefmt` for all formatting related stuff, so it should really be part of that. Also, consider that everything that `treefmt` does is static code analysis (formatting, linting, ...), which is far less expensive than any eval or building - and thus more easily run in CI on *every* change. So static analysis should ideally not be tied to requiring `nix-build` anything, because that would limit it's usefulness.

> At the very least the invocation should be available as a single command in the devshell, as the other helpers.

With treefmt, there is no need for another invocation of anything. treefmt will just handle *everything* at once. People should not need to memorize other commands than that.
