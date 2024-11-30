From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rsync build varies according to kernel cmdline ipv6.disable
Date: Sat, 30 Nov 2024 10:43:16 +0000
Message-ID: <360152.c2508918802@nixpkgs.nixlore.dev>
In-Reply-To: <360152@nixpkgs.nixlore.dev>
References: <360152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360152#issuecomment-2508918802
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have two machines, one reproduces cache.nixos.org, the other does not.

It looks like cache.nixos.org has `#define INET6 1`, but my local machine doesn't; it looks as though my local machine has `ipv6.disable=1` set but the others do not.

Seems slightly odd to me that the rsync build would check if the local machine has ipv6 enabled.
```
-|  /* AF_INET6 availability check */
-| #include <stdlib.h>
-| #include <sys/types.h>
-| #include <sys/socket.h>
-| int main()
-| {
-|    if (socket(AF_INET6, SOCK_STREAM, 0) < 0)
-|      exit(1);
-|    else
-|      exit(0);
-| }
-|
-configure.sh:7726: result: no
+configure.sh:7718: $? = 0
+configure.sh:7720: result: yes 
```
