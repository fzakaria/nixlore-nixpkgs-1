From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Wed, 28 May 2025 10:06:33 +0000
Message-ID: <406825.c2915743478@nixpkgs.nixlore.dev>
In-Reply-To: <406825@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#issuecomment-2915743478
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Attrpath generation takes ~ 20-30s per system. Thus, doing this with both paths for all systems in sequence would take max 4 mins. I'd say we could run this as a separate job, independent of everything else.

We can do even better: attrpath generation is using a single core only. Thus, we could run both attrpath generations at the same time in the main eval job. Then we do the purity check for attrpaths already and can error out early in case of a mismatch.

Then we do main eval, then the diff against master, and then we run eval again on the changed attrpaths for purity.

For PRs with 0 rebuilds, the overhead will be 0. And the overhead for release checks scales with the number of changed packages, which is nice.
