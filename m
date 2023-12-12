From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: appimage-run fails to run any appimage
Date: Tue, 12 Dec 2023 23:05:33 +0000
Message-ID: <269721.c1852951324@nixpkgs.nixlore.dev>
In-Reply-To: <269721@nixpkgs.nixlore.dev>
References: <269721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269721#issuecomment-1852951324
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By default if I try to run an appimage .../cache/appimage-run won't even be created.
> I have also tried changing the permissions of the directory and the appimage directory but it didn't fix anything.

Correct, the creation of the directory fails with "Read-only file system", which means this is unrelated to permissions, and instead is a filesystem mounted read-only in that space, permissions won't change the outcome here.

> Anyways using the command you suggested fixes that error but I still don't understand why it's happening in the first place.
> As you can see the cache directory doesn't pose any problems to any other programs except for app-image run.

The link to the *appimage-run* source code you sent in the opening post is only half of the magic used by the tool.
The more relevant part is the *chrootenv* script which is used to isolate the appimage process into a different mount namespace.
The entire *appimage-run* code you linked earlier does therefore run in a different mount namespace with a separate directory structure and some bind mounts.
For instance, the following list of directories is not mounted at all in the namespace:

https://github.com/NixOS/nixpkgs/blob/1a5412e14030d2a00281021d5f8ef05b31027912/pkgs/build-support/build-fhsenv-chroot/chrootenv/src/chrootenv.c#L21

The difficult part here is to determine what causes the filesystem to be read-only in the created mount namespace.
If you check the content of the *appimage-run* wrapper (`cat $(command -v appimage-run)`) you will find the path to the chrootenv binary.
With this binary you can reproduce the environment in which the error occurs, for instance by running this command (replace the path to your chrootenv according to the content of your *appimage-run* wrapper):

```bash
/nix/store/nqkfvyxi0hhaf7k251lxvz50xx41934r-chrootenv/bin/chrootenv $SHELL
```

This will allow you to enter an interactive shell in that environment to determine the root cause.
Despite some genuine effort I have not been able to reproduce any issues, so what that may help pin down what exactly the problem is would be to compare the output of the following command within the chrootenv shell and outside of it:

```bash
findmnt --output TARGET,FSTYPE,OPT-FIELDS,OPTIONS -N $$
```

Any difference in mounted filesystems, especially missing filesystems or diverging options would no doubt be relevant.

Furthermore double check whether any of the involved paths have any symlinks in them as these may not necessarily resolve correctly (e.g. if a symlink were to point to */opt* or */bin* which is not present in the chrootenv environment this would fail), using *realpath* for instance.

---

As a side-note:

> Yes I have set XDG_CACHE_HOME to a path in my users home directory. […] I choose to set it to the default value suggested in the freedesktop standard.

FYI: The [XDG Base Directory Specification](https://specifications.freedesktop.org/basedir-spec/basedir-spec-latest.html) refers to `$HOME/.config`, not `$HOME/.local/config`.
