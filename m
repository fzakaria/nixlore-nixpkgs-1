From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] granted: 0.37.0 -> 0.38.0
Date: Mon, 03 Mar 2025 16:02:15 +0000
Message-ID: <386691.r2654558670@nixpkgs.nixlore.dev>
In-Reply-To: <386691@nixpkgs.nixlore.dev>
References: <386691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386691#pullrequestreview-2654558670
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please fix the `pname` usage.

Drive-by question, as I was driven here from nix-community/home-manager#6549.

---

Why there is a `withFish` option on the package? Is it because of the `substituteInPlace` (and reducing the closure size)?

If so, could it simply use:
```
substituteInPlace $out/share/assume.fish \
        --replace /bin/fish fish
```

And rely on the user's `PATH` containing `fish`?
