From: "not-my-profile" <not-my-profile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: don't crash interactive driver for failed subtests
Date: Wed, 08 Jan 2025 07:41:39 +0000
Message-ID: <370334.c2576949492@nixpkgs.nixlore.dev>
In-Reply-To: <370334@nixpkgs.nixlore.dev>
References: <370334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370334#issuecomment-2576949492
X-GitHub-Login: not-my-profile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you misunderstood. This commit does not change the semantics of `subtest` (in the mode that really matters which is non-interactive mode). It merely fixes the bug that a failed subtest crashes the whole interactive REPL which sucks for developing and debugging tests (because it also shuts down running VMs which take some time to start).

Sidenote: I'd be curious how grouping output causes reproducibility issues.
