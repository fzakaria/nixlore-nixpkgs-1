From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixpkgs-manual: enable Markdown formatting with Prettier (using markdown lists)
Date: Mon, 02 Jun 2025 00:55:02 +0000
Message-ID: <406256.c2928238223@nixpkgs.nixlore.dev>
In-Reply-To: <406256@nixpkgs.nixlore.dev>
References: <406256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406256#issuecomment-2928238223
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have [tried implementing](https://github.com/prettier/prettier/pull/17539) it on Friday but it turns out Prettier is [stuck on ancient version of Markdown parser](https://github.com/prettier/prettier/issues/11828) which is not compatible with the definition list plug-in. There is an [older plug-in](https://www.npmjs.com/package/remark-deflist) but it is not clear how well that will work.

---

I also tried using pandoc for formatting, as that is what we [used during the initial conversion](https://github.com/NixOS/nixpkgs/issues/105243#issuecomment-746529449) ([final script](https://github.com/NixOS/nixpkgs/blob/f9969bf7f6a6ab7e0fadd889ddd9fa6ad8cc5288/maintainers/scripts/db-to-md.sh#L85)). Something like this should work:

```sh
pandoc -f markdown -t markdown+backtick_code_blocks --wrap none --tab-stop=2 doc/build-helpers/testers.chapter.md -o doc/build-helpers/testers.chapter.md
```

However, that also has bugs when dealing with definition lists: https://github.com/jgm/pandoc/issues/10889, https://github.com/jgm/pandoc/issues/10890, https://github.com/jgm/pandoc/discussions/10891

Should be pretty easy to fix, though. I can do that later if desired.

---

Another option would be reusing the same parser that we use for our toolchain, which has its own [formatter](https://markdown-it-py.readthedocs.io/en/latest/using.html#markdown-renderer).
