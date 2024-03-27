From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin: setup hook to fix dylib references
Date: Wed, 27 Mar 2024 00:38:48 +0000
Message-ID: <299088.c2021715197@nixpkgs.nixlore.dev>
In-Reply-To: <299088@nixpkgs.nixlore.dev>
References: <299088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299088#issuecomment-2021715197
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As I understand it, on Linux the fixupPhase does this automatically, correct?

I'd be surprised if that were the case. It feels like `autoPatchelfHook` is roughly equivalent to the combination of `fixDarwinDylibNames` and the one of this PR, but the two existing hooks are optional, probably because they're not required in the vast majority of cases. (`autoPatchelfHook` has unresolved bugs, also).

Anyway, I think it would be a great idea to implement an `autoPatchmachoHook` on Darwin (look at [the crime I did two years ago](https://github.com/NixOS/nixpkgs/blob/05c97b5ac33fc602a110a19f1f8f53156dd4ff8b/pkgs/servers/samba/4.x.nix#L200-L216)!). Do we still have time to find a mentor and turn that into a GSoC project?
