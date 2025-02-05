From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level: make package sets composable (reapply)
Date: Wed, 05 Feb 2025 20:40:32 +0000
Message-ID: <376988.c2637977473@nixpkgs.nixlore.dev>
In-Reply-To: <376988@nixpkgs.nixlore.dev>
References: <376988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376988#issuecomment-2637977473
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From my perspective losing referential equality may be worth it. We could retain it, but at the cost of losing the input values for `buildPlatform`.

Ah, right. But if the systems otherwise are considered equal, would we really lose by setting `buildPlatform.input = hostPlatform.input`? Maybe in this case *one* set of original inputs is enough, as long as they end up at the same elaboration.
