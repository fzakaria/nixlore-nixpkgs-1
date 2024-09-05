From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: support dm-verity
Date: Thu, 05 Sep 2024 07:56:10 +0000
Message-ID: <336983.r2281543203@nixpkgs.nixlore.dev>
In-Reply-To: <336983@nixpkgs.nixlore.dev>
References: <336983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336983#pullrequestreview-2281543203
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welp merged before I could review it. Anyways:

My problem with this PR is largely the same as with your previous PR. Your test is too complex to be an effective and maintanable test of generic dm-verity functionality:

1. You should make clear that you test a dm-verity root, i.e. rename the test from dm-verity.nix -> dm-verity-root.nix
2. The test needs to be much simpler. Irrespective of your use-case that you indicated in https://github.com/NixOS/nixpkgs/pull/305999#issuecomment-2074490828, the test should only test the test subject and not a lot of complex setup that you're interested in but which is not relevant for the generic functionality. This is also a question of maintainability, a good test should allow maintainers to maintain the functionality (dm-verity) without having to care too much about bespoke setup around it. To be more concrete: mount a simple writable overlay over `/` instead of mounting etc,var,... separately. That's more than enough to show that a dm-verity root works.
