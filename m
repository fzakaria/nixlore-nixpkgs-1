From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 25.02.5 -> 25.07.5
Date: Wed, 20 Aug 2025 20:38:14 +0000
Message-ID: <425219.r3138161697@nixpkgs.nixlore.dev>
In-Reply-To: <425219@nixpkgs.nixlore.dev>
References: <425219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425219#pullrequestreview-3138161697
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> ### `aarch64-linux`
> ❌ 1 package failed to build:
> 
>     * anki-sync-server

Don't have an `aarch64-linux` machine, but I was able to cross compile this successfully:

```shellSession
$ nix-build -A pkgsCross.aarch64-multiplatform.anki-sync-server
/nix/store/8qrva8ncq7gar20aq0nw2hkrhjjnyz6y-anki-sync-server-aarch64-unknown-linux-gnu-25.07.5
```

It still passes in [nixpkgs-review-gha](https://github.com/eljamm/nixpkgs-review-gha/actions/runs/17108497919) for me as well.

---

The Anki update should be good, so I suggest that we merge this PR first and address other issues separately (darwin, qt platform, ...).

Reviewed-by: eljamm <eljamm@users.noreply.github.com>
