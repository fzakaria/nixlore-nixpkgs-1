From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Sat, 05 Jul 2025 11:13:43 +0000
Message-ID: <388463.c3038784594@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-3038784594
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

strace clearly shows that Dovecot creates the directory with the wrong permissions:
```
260940 newfstatat(AT_FDCWD</var/vmail/jappie.dev/jasper>, "/run/dovecot2/sieve/jasper", 0x7fff4306af00, 0) = -1 ENOENT (No such file or directory)
260940 umask(000)                       = 077
260940 mkdir("/run/dovecot2/sieve/jasper", 0555) = 0
260940 umask(077)                       = 000
```
this is with `sieve_script_bin_path = "${baseDir}/sieve/%{user|username|lower}";`

and these are the permissions of `sieve`:
```
$ ls -lah sieve
total 0
drwxr-xrwx  3 root     root      60 Jul  5 13:01 .
drwxr-xr-x 10 root     root     780 Jul  5 13:00 ..
dr-xr-xr-x  2 dovemail dovemail  40 Jul  5 13:01 jasper
```
any ideas here? If not, I'll try to ask about this on the Dovecot mailing list tomorrow or so
