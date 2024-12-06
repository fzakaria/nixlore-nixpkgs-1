From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: include nixdoc for `lib.fetchers`
Date: Fri, 06 Dec 2024 15:20:18 +0000
Message-ID: <362453.c2523479256@nixpkgs.nixlore.dev>
In-Reply-To: <362453@nixpkgs.nixlore.dev>
References: <362453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362453#issuecomment-2523479256
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This currently fails to build with the following error:

```
Running phase: buildPhase
Traceback (most recent call last):
  File "/nix/store/80y31ypfqbv0qggg15n99akgs49rl8na-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 38, in convert
    self._postprocess(infile, outfile, tokens)
  File "/nix/store/80y31ypfqbv0qggg15n99akgs49rl8na-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 662, in _postprocess
    raise RuntimeError(f"found duplicate id #{target.id}")
RuntimeError: found duplicate id #sec-functions-library-fetchers
```

Confusingly, `#sec-functions-library-fetchers` does not currently exist (as an anchor) in the manual, nor could I find anything resembling it by grepping the documentation.

It could be something like `nixdoc`'s output being somehow included twice, but I do not currently see how that would happen.

@NixOS/documentation-team, I may need some help with that.  >_>'
