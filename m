From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sddm-tokyo-night: init at 0-unstable-2023-06-13
Date: Thu, 31 Jul 2025 06:18:38 +0000
Message-ID: <404816.c3138692841@nixpkgs.nixlore.dev>
In-Reply-To: <404816@nixpkgs.nixlore.dev>
References: <404816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404816#issuecomment-3138692841
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ended up having to add another commit anyways. No idea how rebasing works, but I hope it's ok.

You’ll need to rebase your commits, but don’t worry—I can guide you through it!

**First steps:**
1. Please make the requested changes in your code.
2. You can either create a new commit for these changes or amend your previous commit using `git commit --amend`. Since we’ll be rebasing next, either approach is fine.

---

### **Rebasing Goals**
1. The `maintainers: add tohmais` commit should come *before* the package initialization commit.
2. All package initialization commits should be squashed (combined) into a single commit.

---

### **How to Rebase**
We can do this in one go with an interactive rebase:

```sh
git rebase -i HEAD~4
```

This will open your configured editor with a list of the last 4 commits.

**In the editor:**
1. Move the line for the `maintainers: add tohmais` commit so it comes *before* the package init commits.
2. Leave the first `pick` for the maintainer commit and the first package init commit.
3. For the remaining package init commits, change `pick` to `fixup` (or just `f`). This will squash them into the first package init commit.
4. Save and close the editor.

After the rebase, you’ll need to force-push your branch:

```sh
git push --force
```

---

If you run into any issues or have questions during the process, let me know and I’ll be happy to help!
