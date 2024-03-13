From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spell checking broken in Tuba 0.6.3
Date: Wed, 13 Mar 2024 17:20:31 +0000
Message-ID: <295026.c1995065248@nixpkgs.nixlore.dev>
In-Reply-To: <295026@nixpkgs.nixlore.dev>
References: <295026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295026#issuecomment-1995065248
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I roughly investigated the current situation of spell checkers under NixOS. Almost all GTK packages use `enchant` directly or indirectly, which is a frontend for `hunspell`, `aspell`, `hspell` (the "hebrew" provider you've seen), and `nuspell` (seems like just a better hunspell). While `hspell` has a built-in dictionary, both `hunspell` and `aspell` split the dictionary into packages according to language, and you are expected to install them (in your system configuration, home-manager, or nix profile) from `hunspellDicts` and `aspellDicts` set.

You can check them by
```
=> nix-shell -p enchant --command 'enchant-lsmod-2 -list-dicts'
he (hspell)
```

You can see it iterating throw your profile relative directories by `strace` that command:

```
openat(AT_FDCWD, "/run/current-system/sw/lib/aspell", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/var/nix/profiles/default/lib/aspell", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/etc/profiles/per-user/aleksana/lib/aspell", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/home/aleksana/.local/state/nix/profile/lib/aspell", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/profile/lib/aspell", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/home/aleksana/.nix-profile/lib/aspell", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/j6ip8sa6xwi8g99hksix61y0c0vi08sg-aspell-0.60.8.1/lib/aspell", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 3
```

In a word, this is probably not a bug. This is a feature designed to reduce closure size. If you have more suggestions about it, you are welcome to raise a more generic issue.
