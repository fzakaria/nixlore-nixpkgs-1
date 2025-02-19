From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: install C.utf8 into locale dir instead of archive
Date: Wed, 19 Feb 2025 00:01:58 +0000
Message-ID: <382522.c2667193461@nixpkgs.nixlore.dev>
In-Reply-To: <382522@nixpkgs.nixlore.dev>
References: <382522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382522#issuecomment-2667193461
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have confirmed that this works!

Test cases
```
# Setup
$ podman run -it --rm -v /nix:/nix ubuntu:latest
> apt install strace cowsay language-pack-en
```

```
# Proof that C.UTF8 falls back
> LANG=C.UTF8 strace -f -e open,openat /nix/store/2k7w1366liwn8vxkrl9jsd7s87ydpzzj-cowsay-3.8.4/bin/cowsay hello 2>&1 | grep locale
openat(AT_FDCWD, "/usr/lib/locale/locale-archive", O_RDONLY|O_CLOEXEC) = 3
openat(AT_FDCWD, "/nix/store/vckzn6k0648yas09c58aq05bav82l46x-glibc-2.40-66/lib/locale/C.utf8/LC_IDENTIFICATION", O_RDONLY|O_CLOEXEC) = 3
```

```
# Locales that exist in the locale-archive do not fall back
> LANG=en_US.UTF8 strace -f -e open,openat /nix/store/2k7w1366liwn8vxkrl9jsd7s87ydpzzj-cowsay-3.8.4/bin/cowsay hello 2>&1 | grep locale
openat(AT_FDCWD, "/usr/lib/locale/locale-archive", O_RDONLY|O_CLOEXEC) = 3
```


Very nice turn around time @Ma27!
