From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: clarify guidelines for `meta.mainProgram`
Date: Mon, 05 Feb 2024 16:05:45 +0000
Message-ID: <281490.c1927336508@nixpkgs.nixlore.dev>
In-Reply-To: <281490@nixpkgs.nixlore.dev>
References: <281490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281490#issuecomment-1927336508
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with `pname` is that the `pname` and executable name aren't guaranteed to be the same. If we're the ones controlling the executable name however, using the constant which controls it as the `mainProgram` sounds reasonable to me.

There are even some builders where `pname` is always the executable name (I know of buildFHSEnv) where we could set `mainProgram` to `pname` by default.

Those are rather special cases though. These guidelines are more intended for your regular run-of-the-mill `mkDerivation` package and they're guidelines, not strict rules.
