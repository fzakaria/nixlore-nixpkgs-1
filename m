From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/codeowners-v2: only run if github.repository_owner is NixOS
Date: Sat, 11 Jan 2025 13:24:14 +0000
Message-ID: <360286.c2585268724@nixpkgs.nixlore.dev>
In-Reply-To: <360286@nixpkgs.nixlore.dev>
References: <360286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360286#issuecomment-2585268724
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil LGTM, WDYT?

---

side note: I stumbled across the odd behavior of OWNERS and the review requests, again.

Note that in this PR we only request review from you, @infinisil, not from the others who are often pinged for CI changes. This is because:

```
/.github/workflows @NixOS/Security @Mic92 @zowoq @infinisil @azuwis
[...]
/.github/workflows/codeowners-v2.yml @infinisil
```

The latter overwrites the former.

But is this really what we want here? The security team should be notified about **all** CI-related changes, right?

I think we should change the logic for code owner reviews, to always consider all matches and not only the most specific one.
