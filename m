From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciscoPacketTracer8: fix build with noBrokenSymlinks
Date: Sun, 09 Feb 2025 17:49:18 +0000
Message-ID: <380309.r2604323857@nixpkgs.nixlore.dev>
In-Reply-To: <380309@nixpkgs.nixlore.dev>
References: <380309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380309#pullrequestreview-2604323857
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Either `${fhs-env}/usr` never existed or it was removed in some update or refactor.

So this seems to have been introduced in #356289, which claims:

> This PR is mostly a revert of https://github.com/NixOS/nixpkgs/commit/2920b6fc16a9ed5d51429e94238b28306ceda79e with additional refactors and the addition of wayland for newer versions of packet tracer.

It seems like the link was not created before that commit, so it seems to be newly-introduced in #356289.

Since then, there was only one commit for that file, which very likely didn't change anything.

So my best guess would be: It was not required from the beginning when it was introduced.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
