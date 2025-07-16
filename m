From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-jdk: fix with structured attrs
Date: Wed, 16 Jul 2025 22:08:18 +0000
Message-ID: <425529.c3081334246@nixpkgs.nixlore.dev>
In-Reply-To: <425529@nixpkgs.nixlore.dev>
References: <425529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425529#issuecomment-3081334246
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I pushed something that appears to fix the font issue. please review.

PyCharm builds and works, and jcef does not segfault in markdown! (unlike the fix from the alternative PR)

However, there is a cursor theme bug (no theme), like [in the days when this stuff was not built from source](https://github.com/NixOS/nixpkgs/issues/160468#issuecomment-1046798536). I never figured root cause of it.

This feels so hackish overall :c 
I think it's better to wait until the `__structuredAttrs` fix (from https://github.com/NixOS/nixpkgs/pull/425773) gets applied to all JDKs and reaches master. 
Before that happens, `separateDebugInfo` and `__structuredAttrs` should be set to false.
After that... we can think about whats going on here
