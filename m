From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.reflex: disable flaky test
Date: Mon, 07 Jul 2025 18:21:07 +0000
Message-ID: <423001.c3046135964@nixpkgs.nixlore.dev>
In-Reply-To: <423001@nixpkgs.nixlore.dev>
References: <423001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423001#issuecomment-3046135964
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage I'm not sure what more I can do. 

Before this fix, the problem shows up under `nixpkgs-review` but not under `nix-build`. The build log from review truncates the strings such that I can't point to a specific error. There's nothing in the upstream repo's issues. There's not enough detail to file an issue.

Blame on the test shows numerous changes since the release in nixpkgs. https://github.com/reflex-dev/reflex/blame/35da6a25a2e9f3eb9ca200d3f40e94fe2afb5e05/tests/units/test_state.py#L2205

I locally overrode the dependenies to build the next release and it didn't show the bug, so I said it "appears" fixed. I can't get any more precise on this as it's apparently flaky and may be due to an interaction in our infrastructure.
