From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Mon, 19 Feb 2024 13:41:34 +0000
Message-ID: <289593.r1888395843@nixpkgs.nixlore.dev>
In-Reply-To: <289593@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#pullrequestreview-1888395843
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the clarification... while I still don't like the garbage empty directories, I think this is fine and having support for `DynamicUser` is something I wanted to have for a long time.

There also seems to be an unrelated commit (765a09e53257149a7470ecf9cc5b988cecc6860c) in this branch, was it pushed by accident?

One thing I'd like to see before this is merged are tests for the `ProtectSystem` option and more thorough tests for the `DynamicUser` case (I'd probably just parametrise the existing tests), because using either of these options should not increase the attack surface and *if* that's the case the test should fail.
