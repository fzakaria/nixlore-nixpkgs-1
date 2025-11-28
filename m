From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add usrBinEnv setup hook for running scripts with `#!/usr/bin/env` shebang during build without patching them
Date: Fri, 28 Nov 2025 17:37:14 +0000
Message-ID: <319420.r3519616839@nixpkgs.nixlore.dev>
In-Reply-To: <319420@nixpkgs.nixlore.dev>
References: <319420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319420#pullrequestreview-3519616839
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I recently ran into a situation where a package that I was working on was trying to access `/usr/bin/env` at build time. I probably could get that package to build successfully by using [`patch-shebangs.sh`](https://nixos.org/manual/nixpkgs/stable/#patch-shebangs.sh) but that probably wouldn’t be ideal. Having something like the setup hook from this pull request would be really useful to me.

That being said, I think that this pull request needs work before it can be merged. I created [a `tobias/usr-bin-env-hook-proposals` branch](https://codeberg.org/JasonYundt/nixpkgs-backup/src/branch/tobias/usr-bin-env-hook-proposals) that has a modified version of the changes from this pull request. Here’s what I changed:

- I rebased this pull request on 06f4ba94dadb3e4146957a4060d751aa3e1dda20 (a newer commit from the `master` branch).

- I changed the value of the new package’s `name` attribute from `"create-usr-bin-env"` to `"create-usr-bin-env-hook"`. The new name makes it more clear that this is a setup hook (as opposed to a hypothetical package that would be responsible for creating `/usr/bin/env` on a NixOS system).

- I changed the new package’s attribute name from `usrBinEnv` to `create-usr-bin-env-hook`. This makes the new package follow [the guidelines in `pkgs/README.md`](https://github.com/NixOS/nixpkgs/blob/06f4ba94dadb3e4146957a4060d751aa3e1dda20/pkgs/README.md#package-naming) more closely:

    > - For the package attribute name:
    >
    >   - \[…\]
    >
    >   - New attribute names _should_ be the same as the value in `pname`.

    The new package can’t have a `pname` value because the new package is created using [`pkgs.makeSetupHook` which only supports `name` and not `pname`](https://nixos.org/manual/nixpkgs/unstable/#sec-pkgs.makeSetupHook). That being said, even though the new package doesn’t technically have a `pname` value, I still thought that it would be within the spirit of the rules to make the attribute name match the `name` value.

- I changed the commit message so that it fits the style recommended by `CONTRIBUTING.md` and related documentation (see [here](https://github.com/NixOS/nixpkgs/blob/06f4ba94dadb3e4146957a4060d751aa3e1dda20/CONTRIBUTING.md#commit-conventions) and [here](https://github.com/NixOS/nixpkgs/blob/06f4ba94dadb3e4146957a4060d751aa3e1dda20/pkgs/README.md#commit-conventions)). I also changed the sentence from the original commit message so that it says “\[…\]for running scripts with \`#!/usr/bin/env\` shebang**s** during build**s**\[…\]” instead of “\[…\]for running scripts with \`#!/usr/bin/env\` shebang during build\[…\]”.

- I created a bunch of fixup commits. Each fixup commit contains an explanation for why I think that the change from the fixup commit should be made.

Here’s what you can do to review my `tobias/usr-bin-env-hook-proposals` branch and incorporate some or all of its changes into this pull request:

Click here to show or hide instructions.
1. Change directory into a clone of the Nixpkgs repository by running this command:

    ```bash
    cd <path to nixpkgs repo>
    ```
1. Make sure that your local copy of the Nixpkgs’s `master` branch is sufficiently up-to-date by running this command:

    ```bash
    git switch master && git pull
    ```
1. Create a local copy of my `tobias/usr-bin-env-hook-proposals` branch by running this command:

    ```bash
    git remote add codeberg-JasonYundt https://codeberg.org/JasonYundt/nixpkgs-backup.git && git fetch codeberg-JasonYundt && git switch --track codeberg-JasonYundt/tobias/usr-bin-env-hook-proposals
    ```
1. Read through my commits and the code that they change. I recommend using `git log --reverse --patch master..` to read through the commits, but it doesn’t really matter how you do it.

1. If there are any fixup commits that you don’t like, then use `git rebase --interactive` to drop those fixup commits.

1. If there are any fixup commits that you do like, then incorporate them into this pull request by following these instructions:

    1. Figure out the hash for the first commit in the `tobias/usr-bin-env-hook-proposals` branch by running this command:

        ```bash
        git cherry -v master HEAD | head --lines=1
        ```
    1. Squash the commits in your local copy of the `tobias/usr-bin-env-hook-proposals` branch by running this command:

        ```bash
        git rebase --autosquash <hash>^
        ```
    1. Switch to your local `tobias/usr-bin-env-hook` branch by running this command:

        ```bash
        git switch tobias/usr-bin-env-hook
        ```
    1. Make your local `tobias/usr-bin-env-hook` branch the same as your local `tobias/usr-bin-env-hook-proposals` branch by running this command:

        ```bash
        git reset --hard tobias/usr-bin-env-hook-proposals
        ```
    1. Push a new version of this pull request by running this command:

        ```bash
        git push --force
        ```
Two of the fixup commits from the branch that I created add [`meta.maintainers`](https://nixos.org/manual/nixpkgs/unstable/#var-meta-maintainers) attributes. At the moment, the values of those attributes is `[ lib.maintainers.jayman2000 ]`. @bergkvist If you decide to incorporate either or both of the fixup commits that add `meta.maintainers` attributes, then you may want to add yourself to the maintainers list(s).
