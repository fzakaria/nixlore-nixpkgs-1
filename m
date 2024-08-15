From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support embedding recipe of MELPA packages when generating the index (`recipes-archive-melpa.json`)
Date: Thu, 15 Aug 2024 15:31:40 +0000
Message-ID: <334888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334888
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

This is a potential improvement of Nixpkgs Emacs infra.

Currently, when generating index for MELPA packages, their recipes are downloaded and then hashed.  The url (actually, the git commit to construct the url is stored) and hash of a recipe are stored in the index (`recipes-archive-melpa.json`).  When building one of these packages, its recipe is downloaded **again** using the stored url and hash.

If we embed the recipe itself into the generated index, then there is no need to download it again at build-time.

Note that this may even **decrease** the index file size because the git commit **and** content hash of a recipe are replaced with its content and usually the content is smaller.  To further decrease the index size, we can store the smaller one.  But I am afraid it only brings marginal improvement.

### Additional context

- This potential improvement is proposed in https://github.com/NixOS/nixpkgs/pull/330589#discussion_r1717900614.
- Also mentioned in the "Record less info" section of https://github.com/NixOS/nixpkgs/issues/327064#issue-2407355768
- Related PRs
  - the first part and easy part: https://github.com/NixOS/nixpkgs/pull/334955

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334888
