From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pipewire: add configPackages options
Date: Wed, 28 Feb 2024 20:36:25 +0000
Message-ID: <282377.c1969875396@nixpkgs.nixlore.dev>
In-Reply-To: <282377@nixpkgs.nixlore.dev>
References: <282377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282377#issuecomment-1969875396
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Also, this change will not affect most Pipewire users

If this was really a non-issue, we wouldn't be getting so many reports of it in the Discord...

Beginners will often copy-paste snippets of pw config to get basic functionality working, and this PR (which I again mention has no test cases) will break config for all of these users who definitely are not among those who "know what they're doing".
Even if they know what they are doing with pw that does not necessitate that they know what they are doing on the NixOS side to be aware of packaging (e.g. `pkgs.writeText`) to use `configPackages` directly.
I myself had some issues translating the "pw JSON" (a bespoke format) into compliant JSON to work with `extraConfig` - I don't think even that option solves the breakage issue.

I really cannot get behind this logic of "people who use NixOS must know what they're doing, so let's break things for everyone without feedback, or even being aware of who is affected".
