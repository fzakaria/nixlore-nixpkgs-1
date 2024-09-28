From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] php83: 8.3.11 -> 8.3.12, php82: 8.2.23 -> 8.2.24, php81: 8.1.29 -> 8.1.30
Date: Sat, 28 Sep 2024 15:33:56 +0000
Message-ID: <344937.c2380710802@nixpkgs.nixlore.dev>
In-Reply-To: <344937@nixpkgs.nixlore.dev>
References: <344937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344937#issuecomment-2380710802
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `ext-soap` there's a patch to be reverted:

```
┃ error: build of '/nix/store/r6xav17zjizj5kby85d55fnk4m4fv4nv-php-soap-8.2.24.drv' on 'ssh-ng://tum-graham?&' failed: builder for '/nix/store/r6xav17zjizj5kby85d55fnk4m4fv4nv-php-soap-8.2.24.drv' failed with exit code 1;
┃        last 11 log lines:
┃        > Running phase: unpackPhase
┃        > unpacking source archive /nix/store/5fsvg108j89aivid9f6vs526fyf3gapq-php-8.2.24.tar.bz2
┃        > source root is php-8.2.24
┃        > setting SOURCE_DATE_EPOCH to timestamp 1727215960 of file php-8.2.24/win32/wsyslog.c
┃        > Running phase: patchPhase
┃        > applying patch /nix/store/vfmsv14ss5l89k63rlx0g6dcmvpbvrlk-1b52ecd78ad1a211a4a9db65975df34d2539125b.patch
┃        > patching file ext/soap/tests/bugs/bug55639.phpt
┃        > Reversed (or previously applied) patch detected!  Assume -R? [n]
┃        > Apply anyway? [n]
┃        > Skipping patch.
┃        > 1 out of 1 hunk ignored -- saving rejects to file ext/soap/tests/bugs/bug55639.phpt.rej
┃        For full logs, run 'nix log /nix/store/r6xav17zjizj5kby85d55fnk4m4fv4nv-php-soap-8.2.24.drv'.
```

Can take care of this in half an hour I guess.
