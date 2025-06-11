From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: refactor, use nixpkgs tree-sitter grammars
Date: Wed, 11 Jun 2025 12:47:32 +0000
Message-ID: <412169.c2962556477@nixpkgs.nixlore.dev>
In-Reply-To: <412169@nixpkgs.nixlore.dev>
References: <412169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412169#issuecomment-2962556477
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this will be as simple as you hope. The queries in grammar sources do not universally apply.

Parsers are generalised, but users of these require queries specific to their use case. This [includes Helix](https://github.com/helix-editor/helix/issues/3019#issuecomment-1179566075). There may be some happy overlap, but the approach may need to more explicitly pair parser (hopefully from existing nixpkgs definitions) and queries for the way Helix uses them.
