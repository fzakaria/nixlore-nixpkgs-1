From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: simplified logic in usage of zipAttrsWith and minor cleanup
Date: Sat, 29 Mar 2025 18:13:50 +0000
Message-ID: <388748.c2763964577@nixpkgs.nixlore.dev>
In-Reply-To: <388748@nixpkgs.nixlore.dev>
References: <388748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388748#issuecomment-2763964577
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> class is already included in `evalModulesArgs`,

This is (unfortunately) not true, because `?`-defaults only apply to the individual binding, whereas an `@` binding like `evalModulesArgs` refers to the original attrset without defaults.
I doubt that this change affects performance significantly, and while the rest of the code was written with optionality in mind (and `or` is essentially free), this works, but it makes the code a bit more fragile.

Fortunately we have a good test suite, so we could perhaps go ahead with it anyway.
