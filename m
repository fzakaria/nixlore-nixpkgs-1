From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qmk: ensure plugdev groups exists
Date: Tue, 12 Dec 2023 10:19:13 +0000
Message-ID: <272506.c1851744440@nixpkgs.nixlore.dev>
In-Reply-To: <272506@nixpkgs.nixlore.dev>
References: <272506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272506#issuecomment-1851744440
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’m thinking something along the lines of a warning in case the group is defined but it has no members.

In general that sounds good to me.

There's also the scenario that the wrong user got added to the group, or a user was forgotten to be added to the group. Arguably that's a less likely scenario, but it will also produce a silent error.

Either way, adding safeguards to prevent empty groups seems out of scope for this PR and requires more thought. E.g. will we need the possibility to disable the warning (for some groups) in context of mutable users or DynamicUser=, etc.?
