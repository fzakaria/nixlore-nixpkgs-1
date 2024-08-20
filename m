From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: 2.317.0 -> 2.319.0
Date: Tue, 20 Aug 2024 16:36:41 +0000
Message-ID: <333253.c2299287423@nixpkgs.nixlore.dev>
In-Reply-To: <333253@nixpkgs.nixlore.dev>
References: <333253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333253#issuecomment-2299287423
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hash` in `deps.nix` is not supported on 24.05 apparently. This means all  the  automatic backport PRS from now on will fail to evaluate. Should we maybe consider `s/hash/sha256` again? Otherwise backport PRs need to be done manually from now on. And given that `github-runners` is a time-sensitive package (It will just break if you don't update quickly enough) that might add too much extra burden.
