From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mesonEmulatorHook:_don=E2=80=99t_use_`lib.escap?= =?utf-8?q?eShellArg`?=
Date: Sat, 24 Aug 2024 16:41:11 +0000
Message-ID: <336890.c2308451578@nixpkgs.nixlore.dev>
In-Reply-To: <336890@nixpkgs.nixlore.dev>
References: <336890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336890#issuecomment-2308451578
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wish the format was

```
Merge #123: PR title

…PR cover letter…
```

rather than

```
Merge pull request #123 from somebody/useless-branch-name

PR title
```

Maybe I should set up an alias to `jj git push` with a nicer branch name. OTOH, my experience is that other people’s manually‐written branch names are often not very useful or accurate either, and I’m kind of glad to still not be spending time thinking of both a branch name *and* a PR title… I guess I could make it synthesize a branch name from the PR title, though.

Here’s something disgusting you might like that I just cooked up to make the Nixpkgs log a lot more readable:

```bash
git log --oneline --first-parent --pretty='%h %s@@ %w(999,0,1)%b' | sed 's/ Merge pull request \(#[[:digit:]]*\).*@@ \(.\{1,\}\)/ \2 (\1)/; s/@@.*//; /^ /d; /^$/d'
```
