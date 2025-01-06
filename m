From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] testers.testBuildFailure: fix structuredAttrs support
Date: Mon, 06 Jan 2025 21:37:20 +0000
Message-ID: <371337.c2573971220@nixpkgs.nixlore.dev>
In-Reply-To: <371337@nixpkgs.nixlore.dev>
References: <371337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371337#issuecomment-2573971220
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ideally, I'd add a regression test for this. But I don't see any existing tests to add to; `tests.testers` is just an alias for `testers`...
> 
> Or is there a test file somewhere I missed?

Turns out I'm blind. `tests.testers` is not an alias, but is an actual test file.

I've added some basic tests that piggy-back on existing tests. However the multiOutput test is failing with structuredAttrs...

```
$ nix log /nix/store/b5x26d73b0nxxlh6anph4xj50f9lpnzi-testBuildFailure-multiOutput.drv
grep: /nix/store/3siwh00k6n76maya58scqizahw1pm31b-fail-structuredAttrs-dev/testBuildFailure.log: No such file or directory
```

I haven't had chance to debug yet, but my initial thoughts are:
Maybe the _default_ output is not guaranteed to be the _first_ output in the structured associative array?

EDIT: yes, with `__structuredAttrs`, the `$outputs` associative-array is unordered, so `${outputs[0]}` might not be the "default" output.

EDIT2: I'm wondering if it'd be best to simply write the states&logs to _all_ outputs, instead of attempting to detect the "default"?

EDIT3: reading through [the docs](https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/multiple-output.chapter.md), it does seem like the output order is significant. Therefore it seems like an oversight in `structuredAttrs` that the order is not preserved 🤔

EDIT4: For now, I've solved this by passing in the "default" output name using `replaceVars`. I'd rather find a neater way, but at least the new tests are passing now.
