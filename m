From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: don't crash interactive driver for failed subtests
Date: Tue, 07 Jan 2025 05:28:51 +0000
Message-ID: <370334.c2574421250@nixpkgs.nixlore.dev>
In-Reply-To: <370334@nixpkgs.nixlore.dev>
References: <370334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370334#issuecomment-2574421250
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm not sure if i support that.

The semantics of our `subtest` were never intended to provide fails in isolation without interrupting the rest of the test.
Historically, subtests were only meant to group output in the logs (which we don't have anymore due to reproducibility issues)

I'd rather suggest adding another subtest variant that catches exceptions.
