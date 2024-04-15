From: "alejandro-colomar" <alejandro-colomar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-pages: 6.05.01 -> 6.7
Date: Mon, 15 Apr 2024 23:02:16 +0000
Message-ID: <300797.c2057953709@nixpkgs.nixlore.dev>
In-Reply-To: <300797@nixpkgs.nixlore.dev>
References: <300797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300797#issuecomment-2057953709
X-GitHub-Login: alejandro-colomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Because why would a pipe be a problem for installing? Just create the file, suck the input file in a loop, and write to file what you get from the input file (in this case the input pipe).
> 
> It's not a pipe, it's an on-disk file that is probably a symlink to something that resolves to the same thing that the stdin file descriptor does...

AFAIK, install(1) behaves well (follows) on symlinks.

```
alx@debian:~/tmp/sl$ ls -l
total 4
-rw-rw-r-- 1 alx alx 4 Apr 16 00:58 a
lrwxrwxrwx 1 alx alx 1 Apr 16 00:59 b -> a
alx@debian:~/tmp/sl$ cat a
aaa
alx@debian:~/tmp/sl$ install -m644 b c
alx@debian:~/tmp/sl$ ls -l
total 8
-rw-rw-r-- 1 alx alx 4 Apr 16 00:58 a
lrwxrwxrwx 1 alx alx 1 Apr 16 00:59 b -> a
-rw-r--r-- 1 alx alx 4 Apr 16 00:59 c
alx@debian:~/tmp/sl$ cat c
aaa
```

So if it tries to read `/dev/stdin`, it should end up reading the input pipe.  Why should it care about it changing while reading?
