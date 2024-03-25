From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Sage: Fix on Darwin
Date: Mon, 25 Mar 2024 09:20:34 +0000
Message-ID: <264126.c2017542458@nixpkgs.nixlore.dev>
In-Reply-To: <264126@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126#issuecomment-2017542458
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some commits of this PR seem ready, even if the full objective of building Sage is not yet complete. Would you mind splitting mergeable commits to a separate PR? This way, I can review and merge them sooner. 

By the way, I don't have a Darwin machine, so all I see on the Hydra side is a flint3 build failure. Being able to test things on ofBorg would be helpful for me. ioctl errors while building the Singular documentation are a quirk of how the docs get built. But the docs should be thought of as extra tests: Singular in docbuilding mode is just normal Singular, and the `ioctl` error means it terminated unexpectedly, which could also happen during normal usage if provided the same commands. Once you know which doc is failing to build, you can manually run the corresponding Singular invocation to take a proper look at the error. `breakpointHook` can be helpful to look at failed build states, it is described in the Nix manual.

(By the way, there's a comment on the Singular package about using texinfo4, and it no longer makes sense after the move to texinfo. Can you delete the comment? Thanks!)
