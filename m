From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] foundationdb: make operational on nixos
Date: Mon, 03 Feb 2025 12:45:49 +0000
Message-ID: <379091.c2630849911@nixpkgs.nixlore.dev>
In-Reply-To: <379091@nixpkgs.nixlore.dev>
References: <379091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379091#issuecomment-2630849911
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running 7.3.58, I'm getting a very uninformative coredump:

```
$ coredumpctl info 78783
           PID: 78783 (fdbcli)
           UID: 1003 (sirio)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Mon 2025-02-03 12:31:06 UTC (1min 16s ago)
  Command Line: result/bin/fdbcli --version
    Executable: /nix/store/2bjh06k648875mghamj6zn0zrr3ag758-foundationdb-7.3.58/bin/fdbcli
 Control Group: /user.slice/user-1003.slice/session-3.scope
          Unit: session-3.scope
         Slice: user-1003.slice
       Session: 3
     Owner UID: 1003 (sirio)
       Boot ID: 7a6a0994059647f181509c8e7484b9f2
    Machine ID: ec261a26cd2b681a38c69687fd7c6203
      Hostname: staging-foundation-2
       Storage: /var/lib/systemd/coredump/core.fdbcli.1003.7a6a0994059647f181509c8e7484b9f2.78783.1738585866000000.zst (present)
  Size on Disk: 281.9K
       Message: Process 78783 (fdbcli) of user 1003 dumped core.

                Stack trace of thread 78783:
                #0  0x000000000121ada4 n/a (n/a + 0x0)
                #1  0x000000000046be00 n/a (n/a + 0x0)
                #2  0x0000000000479158 n/a (n/a + 0x0)
                #3  0x000000000047cffc n/a (n/a + 0x0)
                #4  0x000000000047befc n/a (n/a + 0x0)
                #5  0x000000000047c4d4 n/a (n/a + 0x0)
                #6  0x000000000047cea4 n/a (n/a + 0x0)
                #7  0x000000000047befc n/a (n/a + 0x0)
                #8  0x000000000047bff0 n/a (n/a + 0x0)
                #9  0x000000000047c4d4 n/a (n/a + 0x0)
                #10 0x0000000000fd4f2c n/a (n/a + 0x0)
                #11 0x0000000000fd54e0 n/a (n/a + 0x0)
                #12 0x000000000045ebc4 n/a (n/a + 0x0)
                #13 0x0000ffff99a26414 n/a (n/a + 0x0)
                #14 0x0000000000461ff0 n/a (n/a + 0x0)
                ELF object binary architecture: AARCH64
```
