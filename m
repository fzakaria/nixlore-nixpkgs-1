From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Sun, 29 Dec 2024 09:58:36 +0000
Message-ID: <368739.c2564671933@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2564671933
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, here you go!

```
sudo btrfs balance start -dusage=5 -musage=0 /
[sudo] password for Kihsir: 
Done, had to relocate 0 out of 28 chunks

[Kihsir@NixOS:~]$ sudo btrfs balance start -dusage=10 -musage=0 /
Done, had to relocate 0 out of 28 chunks

[Kihsir@NixOS:~]$ sudo btrfs balance start -dusage=15 -musage=0 /
ERROR: error during balancing '/': No space left on device
There may be more info in syslog - try dmesg | tail

[Kihsir@NixOS:~]$ sudo btrfs balance start -dusage=14 -musage=0 /
ERROR: error during balancing '/': No space left on device
There may be more info in syslog - try dmesg | tail

[Kihsir@NixOS:~]$ sudo btrfs balance start -dusage=13 -musage=0 /
ERROR: error during balancing '/': No space left on device
There may be more info in syslog - try dmesg | tail

[Kihsir@NixOS:~]$ sudo btrfs balance start -dusage=12 -musage=0 /
Done, had to relocate 0 out of 28 chunks
```
