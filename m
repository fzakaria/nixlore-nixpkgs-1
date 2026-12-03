From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {linux,kmod}: patches for buidling with `CONFIG_MODULES` disabled
Date: Thu, 03 Dec 2026 15:38:37 +0000
Message-ID: <587564.c7383490070@nixpkgs.nixlore.dev>
In-Reply-To: <587564@nixpkgs.nixlore.dev>
References: <587564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587564#issuecomment-7383490070
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203153837.Vhil_KTY_g50TqQn9oy5wV5fxqFANTkOg2_p8_0ECZo@z>

Yes, the `modules` output is now unconditional. Mainly because otherwise accommodating for this change would be quite invasive given that `lib.getOutput` is used heavily and it will silently fallback to using the `out` output instead of failing. Additionally, I'm quite unsure how to best handle a missing derivation, in context of consumers. They already [should] have the logic of handling an empty `modules` output, instead of a missing one. This also breaks the least consumers (none, IMHO) downstream of nixpkgs.

This is the best compromise I could find.
