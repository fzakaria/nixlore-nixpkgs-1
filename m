From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ci/request-reviews: request codeowners from parent folders
Date: Mon, 13 Jan 2025 19:19:44 +0000
Message-ID: <373527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373527
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in https://github.com/NixOS/nixpkgs/pull/360286#pullrequestreview-2547347632.

To check codeowners for the codeowners-v2.yml workflow file, run this:

```
ci/request-reviews/get-code-owners.sh . ci/OWNERS 973017d9{~1,}
```

Before this PR:
```
This PR touches 1 files
File .github/workflows/codeowners-v2.yml is owned by @infinisil
infinisil
```

After:

```
This PR touches 1 files
Path .github/workflows/codeowners-v2.yml is owned by @infinisil
Path .github/workflows is owned by @NixOS/Security @Mic92 @zowoq @infinisil @azuwis
Team NixOS/Security has these members: mweinelt LeSuisse risicle
Path .github is unowned
mic92
risicle
lesuisse
zowoq
mweinelt
azuwis
infinisil
```

Unfortunately, the `codeowners` binary only returns a single line, not the parent lines. Thus we resort to grepping the OWNERS file ourselves. Not pretty, but works.

Lots of whitespace noise, review with whitespace changes invisible.

## Things done

- [x] Tested basic functionality
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/373527
base-commit: 18e5268594ab7a396b81ee480f30d7900e8e5f3c
