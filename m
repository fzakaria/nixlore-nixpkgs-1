From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.illixion.vscode-vibrancy-continued: init at 1.1.44
Date: Thu, 06 Mar 2025 04:42:24 +0000
Message-ID: <386350.c2702789058@nixpkgs.nixlore.dev>
In-Reply-To: <386350@nixpkgs.nixlore.dev>
References: <386350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386350#issuecomment-2702789058
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> whilst using 'Sync Fork' from the Github Web

I think GitHub provides a sync with rebase option as well in PRs? Anyways, you don't need to use GitHub to do periodic merges with master.

```
git fetch upstream
git rebase upstream/master
```

Should rebase the current branch on top of upstream/master. This is equivalent to syncing with master with a rebase on GitHub. This effectively recreates the commits (your commits), with new hash/new timestamps as if they are wholly new commits. This one is preferred when doing merges in contributor (like yours) forks.

However, syncing by "merging" (what you have been doing), is equivalent to `git merge upstream/master`. This preserves the Git history, and does not recreate the commits (yours), but this creates a merge commit as well. To keep a clean commit history, we do not recommend merge commits in contributor forks.

To be honest you don't even need to do periodic merges or rebases, unless there is a merge conflict. (GitHub will show if the PR has a merge conflict). In case of merge conflicts, you need to resolve the merge conflict before rebasing/merging.

As for "squashing" your commits, you can do that, by going into interactive rebase mode `git rebase -i HEAD~6`, an editor in your terminal will pop up. `HEAD~6` is how far you want to go back, since you have six non-merge commits in your history, you should do `HEAD~6`.

You will see something like this in the editor:
```
pick dsdfsf4 commit1This is the commit message
pick fsfstrdsf commit2This is the commit message
```
To squash (merges two commits together), you can change second commit's pick to squash.

```
pick dsdfsf4 commit1This is the commit message
squash fsfstrdsf commit2This is the commit message
```

Again another edit window will pop up asking if you want to edit the new commit message, which would be commit1 message + commit2 message. You can edit however you wish and save, this should complete the squashing.

The reason we recommend squashing "fixup" commits (as in you fixed an issue with the previous commit), is, again, to keep a clean commit history. 

Note that, you will usually need to force push your branch to the remote (GitHub), if you have done any kind of rebase, as GitHub won't allow overriding commit history easily. You can do so by `git push --force`.

If this sounds confusing to you (I am sure it is, it was confusing for me too), you can test git commands in a test repo. There are a lot of tutorials on Youtube to follow for Git.



However, just this once let me fix the commits as the commit history is quite complicated (as in the commit adding you to maintainers list should be the first commit, then the successing commit should add the extension). I will merge after I do so.
