From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/editorconfig: drop and move to treefmt
Date: Fri, 09 May 2025 19:56:19 +0000
Message-ID: <405684.c2867752639@nixpkgs.nixlore.dev>
In-Reply-To: <405684@nixpkgs.nixlore.dev>
References: <405684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405684#issuecomment-2867752639
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a second commit to do the same for the `keep-sorted` workflow. This has a higher impact than the editor config change:
- The runtime is only 1 sec for keep-sorted, so a separate workflow is even more wasted.
- While editorconfig is ideally handled by the editor, keep-sorted is not. UX wasn't that good, so far - but now every keep-sorted problem will just be automatically handled by `treefmt` as well. Super simple.

```
Benchmark 4: treefmt --ci -f keep-sorted
  Time (mean ± σ):     998.1 ms ±   5.9 ms    [User: 1176.2 ms, System: 1026.1 ms]
  Range (min … max):   990.0 ms … 1008.0 ms    10 runs
```
