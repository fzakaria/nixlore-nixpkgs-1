From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wpa_supplicant: Ensure the generated config isn't world-readable
Date: Mon, 20 Nov 2023 18:51:22 +0000
Message-ID: <267693.c1819624454@nixpkgs.nixlore.dev>
In-Reply-To: <267693@nixpkgs.nixlore.dev>
References: <267693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267693#issuecomment-1819624454
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you post the output of `stat /run/wpa_supplicant` and `stat /run/wpa_supplicant/wpa_supplicant.conf` ?

The proposed patch was applied on my current system, so I had to revert that first, but:
```
❯ stat /run/wpa_supplicant/{,wpa_supplicant.conf}
  File: /run/wpa_supplicant/
  Size: 80        	Blocks: 0          IO Block: 4096   directory
Device: 0,21	Inode: 10842       Links: 2
Access: (0750/drwxr-x---)  Uid: (    0/    root)   Gid: (    1/   wheel)
Access: 2023-11-20 18:49:42.646001957 +0000
Modify: 2023-11-20 18:49:26.540869874 +0000
Change: 2023-11-20 18:49:26.540869874 +0000
 Birth: 2023-11-20 18:49:25.861867881 +0000

  File: /run/wpa_supplicant/wpa_supplicant.conf
  Size: 4631      	Blocks: 16         IO Block: 4096   regular file
Device: 0,21	Inode: 10844       Links: 1
Access: (0644/-rw-r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
Access: 2023-11-20 18:49:26.141868703 +0000
Modify: 2023-11-20 18:49:25.932868090 +0000
Change: 2023-11-20 18:49:25.932868090 +0000
 Birth: 2023-11-20 18:49:25.871867911 +0000
```

Note that I did verify I could read PSKs off the file (without `sudo`ing or otherwise elevating my privileges) before reporting the issue:
```
❯ head -n1 /run/wpa_supplicant/wpa_supplicant.conf
network={
```
