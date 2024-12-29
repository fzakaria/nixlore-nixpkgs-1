From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Sun, 29 Dec 2024 09:49:42 +0000
Message-ID: <368739.c2564669987@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2564669987
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, as per your instruction this works
```
sudo btrfs balance start -dusage=0 -musage=0 /
[sudo] password for Kihsir: 
Done, had to relocate 0 out of 28 chunks
```

```
sudo btrfs balance start -dusage=1 -musage=0 /
Done, had to relocate 0 out of 28 chunks
```
However this doesn't
```
sudo btrfs balance start -dusage=0 -musage=1 /
ERROR: error during balancing '/': No space left on device
There may be more info in syslog - try dmesg | tail
```

Here is the `dmesg | tail`
```
[72575.792459] BTRFS info (device nvme0n1p9): balance: start -dusage=0 -musage=0 -susage=0
[72575.792493] BTRFS info (device nvme0n1p9): balance: ended with status: 0
[72593.936698] BTRFS info (device nvme0n1p9): balance: start -dusage=0 -musage=1 -susage=1
[72593.945665] BTRFS info (device nvme0n1p9): 1 enospc errors during balance
[72593.945669] BTRFS info (device nvme0n1p9): balance: ended with status: -28
[72600.110044] BTRFS info (device nvme0n1p9): balance: start -dusage=1 -musage=0 -susage=0
[72600.110081] BTRFS info (device nvme0n1p9): balance: ended with status: 0
```

Which like you stated before 
something is up with the metadata i suppose.
