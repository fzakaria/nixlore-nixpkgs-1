From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lowdown: add flag to disable the Darwin sandbox
Date: Mon, 14 Oct 2024 22:50:02 +0000
Message-ID: <346945.c2412468929@nixpkgs.nixlore.dev>
In-Reply-To: <346945@nixpkgs.nixlore.dev>
References: <346945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346945#issuecomment-2412468929
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’m not sure what you mean about the sandbox setup being fatal and environment variables. It’s lowdown that fails to start up, not Nix.

Yes, so lowdown should not *completely fail* in a way that requires all package maintainers paying attention to macOS by having to have two separate versions of it in a way that *cannot* be correct for any dependents-of-dependents. This PR adds extra configuration in a way that only affects macOS and breaks builds in ways that may only happen in sandboxed Nix builds. Furthermore, it might only affect a second order consumer of lowdown: perhaps there is a lowdown wrapper script in nixpkgs; there is *no way* to correctly write that package, except by always using the unsandboxed variant, if that package can be used by any other packages at build time.

This whole configuration mess is solved by not having sandbox setup failure be fatal, either by requiring an override environment variable to allow that condition (which then just can be set by any second-order dependents), or by issuing a warning and proceeding anyhow.

The solution of having two packages adds more work to everyone on a platform that already has packages randomly break too much due to needing macOS-only changes. This is done in order to "improve security", which would also be achieved by just trying to enable the sandbox every time and just not dying if it doesn't work. I don't see there being any realistic case where even failing sandbox setup silently (let alone with a warning) would be a security issue; executing lowdown from a sandbox is basically only ever going to happen in a nix build, in which case you should not be processing malicious markdown docs. I don't see any conceivable case where the macOS sandbox state and markdown input would be controlled by an attacker without them simply having code execution already.
