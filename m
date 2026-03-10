From: "altano" <altano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netbird: the final config files are world-readable (not from /nix/store)
Date: Tue, 10 Mar 2026 04:36:43 +0000
Message-ID: <371286.c4028604570@nixpkgs.nixlore.dev>
In-Reply-To: <371286@nixpkgs.nixlore.dev>
References: <371286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371286#issuecomment-4028604570
X-GitHub-Login: altano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this fix was complete, @mrshiposha 

That fixes the state directory itself, but the management.json file created underneath it is still world-readable (0644). This file contains the data store encryption key. Here's my system:

```
[root@netbird:/var/lib/netbird-mgmt]# ls -al
total 44
drwxr-x--- 3 root root    4 Mar  9 19:37 .
drwxr-xr-x 9 root root  180 Mar  9 21:26 ..
drwxr-x--- 2 root root    6 Mar  9 21:26 data
-rw-r--r-- 1 root root 2303 Mar  9 21:26 management.json
```

`/var/lib/netbird-mgmt` and `/var/lib/netbird-mgmt/data` are 0750 as configured. But `/var/lib/netbird-mgmt/management.json` is leaked.
