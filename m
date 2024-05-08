From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brickstore: init at 0-unstable-2024-05-02
Date: Wed, 08 May 2024 20:22:41 +0000
Message-ID: <309937.c2101362189@nixpkgs.nixlore.dev>
In-Reply-To: <309937@nixpkgs.nixlore.dev>
References: <309937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309937#issuecomment-2101362189
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would like to figure it out but would it be easier to close this pull, re-clone my fork and start again?

No need, we can solve the issue here! Let me show you how.

You will need to checkout the branch `add-brickstore-package`. Afterwards, you will need to rebase the last 5 commits by running: `git rebase -i HEAD~5`. After that, you will have a list of the 5 commits, and you will just need to replace the `pick` word at the start with the appropriate one:

In your case this is how the rebase file should look like before saving it:

```
pick 9d16a5fb3c26 Last Sync: 2024-05-07 21:00:42 (Xen)
squash 7fed93b6e68f brickstore: init at 2024.5.2 https://github.com/rgriebl/brickstore/releases/tag/v2024.5.2
squash d49b7d30f35a brickstore: v2024.5.2 Adding no-download patch to ensure qcoro is fetched and built via fetchFromGitHub
squash bb280d1bc875 brickstore: v2024.5.2 Fixing editorconfig issue
squash 796ab14da982 Last Sync: 2024-05-08 09:00:41 (Xen)
```

This will squash from 796ab14da982d44775144cd71d0a1271a3afd609 to 7fed93b6e68f92ede655b9bb8319b9fdb8ac1376 into 9d16a5fb3c26655257d84b53b3bf0a05894878ae

After that, you will need to "softly reset" the commit by running `git reset --soft HEAD~1`. Then you can unstage all files except the maintainers one. After that, you will just make a commit to add yourself to the maintainer list and word it as `maintainers: add legojames`. Finally, commit the package with the title `brickstore: init at 0-unstable-2024-05-02`.
