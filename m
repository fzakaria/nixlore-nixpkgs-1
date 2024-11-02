From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: remove `refs/tags/` from github release `meta.changelog`
Date: Sat, 02 Nov 2024 04:09:29 +0000
Message-ID: <353000.c2452849685@nixpkgs.nixlore.dev>
In-Reply-To: <353000@nixpkgs.nixlore.dev>
References: <353000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353000#issuecomment-2452849685
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really understand. How is what you propose any simpler, clearer, or more reliable than using the version like so:

```
changelog = "https://codeberg.org/forgejo/forgejo/releases/tag/v${version}";
```

In my opinion your version is more complex, and needlessly spends compute cycles modifying strings when we already have said string in version. This is all so you don't have to put the `v` in front of version in the URL?

If an upstream is so far off from our versioning that you can't just re-use version, then treat that as the odd-ball that it is. There's no reason to apply premature optimization and complexity everywhere else because of edge cases.
