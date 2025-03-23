From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlTestHook: shutdown on failure
Date: Sun, 23 Mar 2025 12:41:53 +0000
Message-ID: <389938.r2708567008@nixpkgs.nixlore.dev>
In-Reply-To: <389938@nixpkgs.nixlore.dev>
References: <389938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389938#pullrequestreview-2708567008
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sympathetic to the cause, and I will support this workaround, but ultimately we should fix these kinds of problems with more granular builds, where tests run in separate derivations, reusing previous builds.
For the current solution, I have these requests:
- [ ] rename `postgresqlForTesting` to `postgresqlForNixpkgsInternalTesting`
  - out-of-tree users should use the normal postgres (otherwise, we make them test with a version that's not the default version they may use in production)
- [x] avoid input propagation so that users can pick the right postgresql version. Hiding this dependency creates extra complexity and problems:
  - unclear which postgres is used
  - need to learn about the hook before someone can change the postgres version
  - (possibly?) conflict between the propagated postgres and the directly provided postgres
