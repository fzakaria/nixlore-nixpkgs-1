From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lowdown: add flag to disable the Darwin sandbox
Date: Mon, 14 Oct 2024 23:00:06 +0000
Message-ID: <346945.c2412479975@nixpkgs.nixlore.dev>
In-Reply-To: <346945@nixpkgs.nixlore.dev>
References: <346945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346945#issuecomment-2412479975
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that may only happen in sandboxed Nix builds

They happen in all builds on macOS because the sandbox is unconditionally initialized; unsandboxed builds just use a minimal profile. It’s not possible to hold wrong here unless you don’t test on macOS at all. If an executable that wraps `lowdown` should itself be used in downstream Nix derivations, then `lowdown-unsandboxed` can be used in that one. I agree that in that case, `lowdown-unsandboxed` still trying to initialize the sandbox and allowing failure (perhaps with a warning) would be a security improvement from the state before and after this PR, and I’d be happy to review that change if it’s not too invasive a patch.

Previously, such packages would *always* be using the unsandboxed version on `aarch64-darwin`, so using `lowdown-unsandboxed` there would not be a regression from the state before this PR, which I kept minimal because *some* change was necessary as part of the extensive follow‐up work to the Darwin platform improvements in https://github.com/NixOS/nixpkgs/pull/346043 and I thought being explicit about intent was better than the approach of extending the previous bad stripping of the sandboxing to more platforms in https://github.com/NixOS/nixpkgs/pull/346933.

I really think that upstream should be making the decisions about how `lowdown` sandboxes itself, though, rather than us weakening it in ways that can potentially help an exploit chain. It’s probably a marginal case, but I think a pretty strong norm against doing patches to weaken upstream sandboxing is a good thing. If upstream is okay making it fail silently, then I’m okay with it too, but if not then I don’t think we should be making that decision.
