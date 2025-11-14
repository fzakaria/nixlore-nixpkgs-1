From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urbit: 3.1 -> 3.2 (and fix the update script)
Date: Fri, 14 Nov 2025 01:06:45 +0000
Message-ID: <401708.c3530377169@nixpkgs.nixlore.dev>
In-Reply-To: <401708@nixpkgs.nixlore.dev>
References: <401708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401708#issuecomment-3530377169
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why was this not switched to a build from source now that upstream no longer uses bazel?

the actual reason is that nobody bothered.

that said, I think implementing a "proper" from-source build for urbit would be  a waste of time for those reasons:

- urbit runtime updates (as implemented in modal deployment scenarios using the "docking" mechanism) are normally done using the "blessed" upstream binary releases. those binaries are static, so they work well on any distro by design. there is no technical problem for nixpkgs to fix here, and no particular call to be holier than the upstream that I can see. in fact, if you run urbit the way it is documented, you'd only ever invoke the /nix/store/ urbit binary once per pier.

- the build logic seems to get totally redone at least once a year, so it's not like you'd switch to a from-source build and could reasonably expect to be "done". :)
