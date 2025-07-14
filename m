From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Mon, 14 Jul 2025 17:49:28 +0000
Message-ID: <409797.c3070443557@nixpkgs.nixlore.dev>
In-Reply-To: <409797@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#issuecomment-3070443557
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@YorikSar Thanks for all your work on this. I'm planning on updating tools (likely [bombon](https://github.com/nikstur/bombon)) to take advantage of this new source of truth this week.

Currently these tools depend on enumerating all `meta` info in a dedicated stage and then fuzzy matching that to derivations based on name/pname. 

Therefore, useful next step is preserving the necessary `meta` fields in the derivation and outputs. I've started a draft to accomplish  this (#420575). This would allow downstream tools like bonbom and sbomnix to directly read the `cpe` identifier(s) for every derivation and output.
