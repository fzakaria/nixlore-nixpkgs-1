From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tmpfiles: escape errors
Date: Fri, 18 Apr 2025 11:36:22 +0000
Message-ID: <399306.c2815291346@nixpkgs.nixlore.dev>
In-Reply-To: <399306@nixpkgs.nixlore.dev>
References: <399306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399306#issuecomment-2815291346
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Escaping newline as `\xa` is incorrect. It would have to be escaped as `\x0a` to be properly decoded again to a newline.

I suspect that this is an oversight in the implementation of `lib.strings.escapeC`. The documentation of the function is vague around the length of hex string it is meant to produce, but since it is intended to produce C‐style escape sequences and both Clang and GCC would only properly decode `\xa` if not followed by another hex character (`[0-9A-Fa-f]`), I believe we should amend `lib.strings.escapeC`.
