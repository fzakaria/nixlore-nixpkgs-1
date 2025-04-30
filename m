From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] check-meta: add a teams attribute
Date: Wed, 30 Apr 2025 04:39:49 +0000
Message-ID: <394797.c2840785444@nixpkgs.nixlore.dev>
In-Reply-To: <394797@nixpkgs.nixlore.dev>
References: <394797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394797#issuecomment-2840785444
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I may have figured it out: see [OWNERS](https://github.com/NixOS/nixpkgs/blob/master/ci/OWNERS#L22) and [the docs](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/about-code-owners). It's subtle: ci was listed without a trailing slash, so it doesn't apply recursively. @NixOS/stdenv was pinged since /pkgs/stdenv/generic/check-meta.nix was touched, that's why @philiptaron got pinged, but changing something in a subdirectory of ci didn't ping the people on the list for ci.

> In this example, @doctocat owns any files in the build/logs directory at the root of the repository and any of its subdirectories.

Note the difference between this and:

> In this example, @octocat owns any file in a `/logs` directory such as `/build/logs`, `/scripts/logs`, and `/deeply/nested/logs`.

So it may be a matter of adding a trailing / or a `/**`.
