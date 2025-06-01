From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove `with lib` usage affecting changelog version
Date: Sun, 01 Jun 2025 17:09:38 +0000
Message-ID: <412535.c2927563031@nixpkgs.nixlore.dev>
In-Reply-To: <412535@nixpkgs.nixlore.dev>
References: <412535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412535#issuecomment-2927563031
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like there is a small edge-case to account for:

I don't think this is a small edge-case, we must be sure not to change anything else. Otherwise we need to check the result of the automatic commit line-by-line.

I suggest a different approach, in steps:
- First do separate replacements only for stuff like `license = with licenses; [ gpl3Plus ];` -> `license = with lib.licenses ...` - those things will still work, no matter whether we keep or remove the `with lib` at the same stage.
- Gradually work towards more complicated patterns - soon, it will make sense to start using tools that rely on the AST, not simple regex. ast-grep, for example - there are some examples how I used it in https://github.com/technowledgy/refactor-tractor
- Last step: Run something like `nixf-diagnose` (frontend for `nixf-tidy`), which will complain about "unused with lib". This can be scripted, aka run the tool, grep for all those "unused with lib" and then replace them. This should not give any false-positives.

The good thing: Those steps can be done as separate PRs, with considerably simpler diffs and scripts, because not everything goes together in one go.
