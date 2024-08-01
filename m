From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {nix,lix,stdenv}: log hook information only if NIX_DEBUG >= 1; provide means to set it
Date: Thu, 01 Aug 2024 15:50:15 +0000
Message-ID: <331383.c2263403123@nixpkgs.nixlore.dev>
In-Reply-To: <331383@nixpkgs.nixlore.dev>
References: <331383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331383#issuecomment-2263403123
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today, my plan is to split this into three PRs:

1. Move the hook logging _as it currently exists_ to only trigger if `NIX_DEBUG` is set, and I'll take @emilazy's feedback that the "sourcing" logs ought to go to `NIX_DEBUG >= 2`. I expect this PR to be accepted and merged, and it will close #328229.

   - https://github.com/NixOS/nixpkgs/pull/331560

2. Provide the hack to build Nix & Lix with `NIX_DEBUG` in the derivation build environment. I expect this PR to be rejected, and anticipate closing it after that rejection. I can live with an overlay for Nix & Lix in my own configuration, and there's enough traces of the discussion to point people at how to do it even if the PR is rejected.

   - https://github.com/NixOS/nixpkgs/pull/331794

3. Make a speculative stdenv patch that uses [structured logging](https://github.com/NixOS/nix/blob/854346045aab8526703d9fb3ebf6e1d0edf39591/src/libutil/logging.cc#L298), in particular the log level mechanism. I expect this PR to generate commentary and not be merged in the end, but it may serve as a place to discuss how the stdenv ought to interweave with Nix logging.

Related PRs and projects I've found from feedback on Matrix and elsewhere:

1. https://github.com/NixOS/nix/pull/3073 (in particular fe9d2f974d41a943b5245dbadbff0d0adab42046)
2. https://github.com/NixOS/nix/pull/6029 
3. [Nix OpenTelemetry sender plugin](https://github.com/lf-/nix-otel) (and more generally https://github.com/NixOS/nix/issues/1710)
5. https://github.com/NixOS/nix/pull/4914 and especially [this comment](https://github.com/NixOS/nix/pull/4914#issuecomment-1008806246) from @roberth.
6. https://github.com/NixOS/nix/issues/749 in the Nix evaluator, closed last week.

Please let me know if there are other links and projects of note.
