From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: Switch to fetching source git instead of source tarball
Date: Mon, 15 Apr 2024 03:16:15 +0000
Message-ID: <304116.r1999935390@nixpkgs.nixlore.dev>
In-Reply-To: <304116@nixpkgs.nixlore.dev>
References: <304116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304116#pullrequestreview-1999935390
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There are more files than just `scripts/addons` absent in release tarball vs. Git. Most are irrelevant, but some are important. Notably `release/datafiles/assets` (from blender-assets repo). We at least need those to be viable.

```
diff -ur blender-4.1.0 blender-git

Only in blender-git/build_files/build_environment/patches: .gitattributes
Only in blender-git .git
Only in blender-git .git-blame-ignore-revs
Only in blender-git .gitignore
Only in blender-git .gitmodules
Only in blender-git lib
Only in blender-4.1.0/release/datafiles/assets: publish
Only in blender-4.1.0/release/datafiles/assets: README
Only in blender-4.1.0/release/datafiles/assets: testing
Only in blender-4.1.0/scripts: addons
Only in blender-git/tests: data
```

What’s the underlying rationale for switching here? As you say, it *is* a *lot* slower to download. The rationale in the PR is just “from what I understand, this is common practice”—in reality it varies quite a bit. In the previous PR it was “to find the tagged sources easier”—but I don’t really understand that. Certainly there *is* some value in using the repos directly (in light of xz), and this would theoretically make it possible to more easily use un-tagged prereleases from Git (in reality it’s a bit complex because the other repos have different lifecycles) (and I have ad-hoc changed to fetchFromGitea to test prereleases before—but I didn’t really care about addons or assets for that). Finally, Blender’s (tarball) build process is quite complex, and I worry about missing something in the future. To be clear: this isn’t me saying “this is a bad idea”, but rather: I’m not totally sure which direction is better.

As an aside: it would be really nice to have an updateScript, as there will be at least three hashes to manually update after this.
