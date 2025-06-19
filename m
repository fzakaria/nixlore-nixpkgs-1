From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchtor: init
Date: Thu, 19 Jun 2025 17:26:25 +0000
Message-ID: <414912.c2988765332@nixpkgs.nixlore.dev>
In-Reply-To: <414912@nixpkgs.nixlore.dev>
References: <414912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414912#issuecomment-2988765332
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Current solution does seem hacky and does not extend to fetchpatch, etc.

No, it works with `fetchpatch`.

```nix
fetchtor {
  fetcher = fetchpatch;
  url = "http://eweiibe6tdjsdprb4px6rqrzzcsi22m4koia44kc5pcjr7nec2rlxyad.onion/tpo/core/tor/-/commit/b2790caacc105a99439da717de2b78f18f297d78.patch";
  hash = "sha256-oPDlt1njSk3bCo36c1lzlY0kGRQsB/GUc2S6o3f3ZDU=";
}
```

Changing literally every other fetcher seems like it would be more disruptive than adding a single composable wrapper, no? Besides, consider something like `fetchgit` where the main repository is in the clearnet but there is a submodule with an onion link. (Unlikely scenario, I know, but...). Seems like a tall order for `fetchgit` to know to engage the Tor proxy in that case. We could add a `useTor` parameter to every fetcher so that the user can specify, but again, that touches the interface of every fetcher, and how is that better than a composable wrapper?
