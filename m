From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright-driver: use upstream chromium build
Date: Fri, 21 Feb 2025 15:35:32 +0000
Message-ID: <383876.c2674870855@nixpkgs.nixlore.dev>
In-Reply-To: <383876@nixpkgs.nixlore.dev>
References: <383876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383876#issuecomment-2674870855
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a strong opinion on this topic but maybe we should just use chromium from playwright bundle as we do for the rest of the browsers (and now for chromium headless shell as well). We can also provide some utility to build custom set of browsers, eg. 
```
playwright-browsers.withBrowsers(b: [
  b.chromium-headless-shell
  b.chromium-from-nixpkgs
  # b.chromium-bundled
  b.firefox, 
  ...
])
```
