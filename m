From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {nixos-container,lsb-release}: use `substitute` rather than `substituteAll`, fix cross-compilation
Date: Tue, 02 Apr 2024 16:03:57 +0000
Message-ID: <300322.c2032458170@nixpkgs.nixlore.dev>
In-Reply-To: <300322@nixpkgs.nixlore.dev>
References: <300322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300322#issuecomment-2032458170
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `shell` substitutions look like the value would come from `buildPlatform`, not `hostPlatform` (the default) like the other substitutions. Does it really exist? `hello.drvPath` doesn't have it. Otherwise I wouldn't be surprised if these packages were broken when cross-compiled.

Right you are. I did the following on `master`:

```
nix-build -A pkgsCross.aarch64-multiplatform-musl.deterministic-uname
```

Then looked at the shebang at the top of the result (which is where `@shell@` expands):

```
/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/bash
```

Then used `file`:

```
$ file /nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/bash
/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/bash: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/ddwyrxif62r8n6xclvskjyy6szdhvj60-glibc-2.39-5/lib/ld-linux-x86-64.so.2, BuildID[sha1]=1098c4d83aff81fd6ddd5bc06fb9442388f4f51d, for GNU/Linux 3.10.0, not stripped
```

Definitely wrong.

It looks like the correct thing to do is use `runtimeShell`.
