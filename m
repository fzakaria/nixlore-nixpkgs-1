From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] update cursor to 0.44.11, add multi-platform support, modify update sh
Date: Tue, 07 Jan 2025 23:23:56 +0000
Message-ID: <371260.c2576414757@nixpkgs.nixlore.dev>
In-Reply-To: <371260@nixpkgs.nixlore.dev>
References: <371260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371260#issuecomment-2576414757
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your merge and push look good. We still have some changes to make, but you navigated the first git hurdles.

Let's take a moment to sort out the commits. Looking at https://github.com/NixOS/nixpkgs/compare/master...aspauldingcode:nixpkgs:cursor-add-platforms I see five commits:

* [formatted, removed with lib](https://github.com/NixOS/nixpkgs/commit/aaa1625d3ce3c0b9f973693b207a11128e78f63a)
* [add aspauldingcode to contributors list](https://github.com/NixOS/nixpkgs/commit/14b5340c91a129c6ac436eda6f8a21125b688bdf)
* [Merge branch 'NixOS:master' into cursor-add-platforms](https://github.com/NixOS/nixpkgs/commit/bfc3d5c74825e839497f7948509fbb533c8959d6)
* [Merge branch 'NixOS:master' into cursor-add-platforms](https://github.com/NixOS/nixpkgs/commit/d95d8ffb9ac2f5d89ea6d2b3ec09aa8f0229ca0a)
* [update cursor to 0.44.11, add multi-platform support, modify update sh](https://github.com/NixOS/nixpkgs/commit/e2a8167fdabe2fc91a47a13e5a53771e0692b8f9)

Notice that I have them with the newest commit first. That's the order you'll see in a `git rebase --interactive`

Here's what reviewers expect to see:
* [code-cursor: add multi-platform support](https://github.com/NixOS/nixpkgs/commit/aaa1625d3ce3c0b9f973693b207a11128e78f63a)
* [maintainers: add aspauldingcode](https://github.com/NixOS/nixpkgs/commit/14b5340c91a129c6ac436eda6f8a21125b688bdf)

This combines all of the code-cursor changes into one commit that is newer than the maintainers change. I also rewrote the names into the nixpkgs standard.

You do it like this:
1. `git rebase -i HEAD~6` (five commits plus one more back)
2. It opens an editor (usually vi) with a list like this (the numbers will be different):
```sh
pick 12345 formatted, removed with lib
pick 23456 add aspauldingcode to contributors list
pick 34567 Merge branch 'NixOS:master' into cursor-add-platforms
pick 45678 Merge branch 'NixOS:master' into cursor-add-platforms
pick 56789 update cursor to 0.44.11, add multi-platform support, modify update sh
pick 67890 ...something else...
```
3. First, edit the list to group all the `package.nix` edits together:
```sh
pick 12345 formatted, removed with lib
pick 34567 Merge branch 'NixOS:master' into cursor-add-platforms
pick 45678 Merge branch 'NixOS:master' into cursor-add-platforms
pick 56789 update cursor to 0.44.11, add multi-platform support, modify update sh
pick 23456 add aspauldingcode to contributors list
pick 67890 ...something else...
```
4. Don't exit the editor yet. Notice how you're changing the maintainers list then working on package.nix? This is what you want. Now let's combine all the package.nix changes by changing "pick" (keep this commit) to "squash" (merge it into its parent, keeping all of the names):
```sh
squash 12345 formatted, removed with lib
squash 34567 Merge branch 'NixOS:master' into cursor-add-platforms
squash 45678 Merge branch 'NixOS:master' into cursor-add-platforms
pick 56789 update cursor to 0.44.11, add multi-platform support, modify update sh
pick 23456 add aspauldingcode to contributors list
pick 67890 ...something else...
```
5. Now save it. You'll be asked to edit the commit message. Change it to a single entry: `code-cursor: add multi-platform support`. Save it. (If you're asked to edit the contributors message, change it to `maintainers: add aspauldingcode`)
6. Look at `git log` to see if your commits now make sense. If they don't, you can run an interactive rebase again to fix it.

## What's next

### Extracting update.sh

Once you have this down to two commits in the right order, I'd like you to move `update.sh` into its own file (named `update.sh`). You then change the passthru setting from `passthru.updateScript = writeScript "update.sh" ''` to `passthru.updateScript = ./update.sh` and save this as a commit named something like "extract update.sh". You'll want to do an interactive rebase after that to swap your package.nix work on top of this.

Why? The whole derivation is getting a bit long and hard to read. We can simplify it by separating the update script into its own file. 

### Fixing the source version update

You'll want to construct all four URLs and their corresponding hashes as shell variables (example: `L86URL="value"`) then call `update-source-version code-cursor "$version" "$LX86HASH" "$LX86URL" --source-key=sources."x84_64-Linux` and so on for the other three versions. 

The goal is for this to be an "all or nothing" update -- either we get good downloads for all platforms on this version and do the update or we skip it for now.

Other than that, I'm confident the rest should be minor fixes.

P.S. We will also need to rebase this atop master again, but let's wait until you've done the steps above.
