From: "b-fein" <b-fein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gentium: 6.200 -> 7.000
Date: Fri, 06 Jun 2025 08:58:12 +0000
Message-ID: <414001.c2948568083@nixpkgs.nixlore.dev>
In-Reply-To: <414001@nixpkgs.nixlore.dev>
References: <414001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414001#issuecomment-2948568083
X-GitHub-Login: b-fein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The font was officially called ‘Gentium Plus’ up to and including release 6.200. Starting with 7.000 it is now called just ‘Gentium’.
I therefore rename the previous `gentium` package to `gentium-plus` and keep it at version 6.200. This way the other packages that may have hard-coded requirements on the ‘Gentium Plus’ name can continue to use it that way; and we now have the `gentium` package name free for the new version of the font (v7.000, ‘Gentium’).

I guess the alternative without renaming and keeping the other packages building in every step would be to do the commits like this:

```
gentium-plus: init at 6.200
    (basically makes a copy of the current gentium package,
    but frees up the gentium name for the version of the font
    and reflects the upstream name better)
sile: use gentium-plus font
    (preparation for the breaking change in gentium)
hottext: use gentium-plus font
    (preparation for the breaking change in gentium)
gentium: 6.200 -> 7.000
gentium-book: init at 7.000
```

That actually looks like a good plan. I’ll do that if there are no objections.

Does that clarify the names and my intention for you?
