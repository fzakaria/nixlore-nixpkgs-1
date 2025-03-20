From: "suzana2314" <suzana2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.glance: "Server Stats" module is broken
Date: Thu, 20 Mar 2025 19:36:50 +0000
Message-ID: <391310.c2741485682@nixpkgs.nixlore.dev>
In-Reply-To: <391310@nixpkgs.nixlore.dev>
References: <391310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391310#issuecomment-2741485682
X-GitHub-Login: suzana2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just out of curiosity, is this working?
> 
> systemd.services.glance = {
>   serviceConfig = {
>     ProcSubset = lib.mkForce "pid";
>   };
> };

No, tried it just now.
This is the default value in the module if I'm not mistaken?

It gives the same error as described in this issue:
```
mar 20 19:33:25 byrgenwerth glance[413928]: 2025/03/20 19:33:25 WARN Getting system info: getting host info: open /proc/stat: no such file or directory
mar 20 19:33:25 byrgenwerth glance[413928]: 2025/03/20 19:33:25 WARN Getting system info: getting core count: open /proc/stat: no such file or directory
mar 20 19:33:25 byrgenwerth glance[413928]: 2025/03/20 19:33:25 WARN Getting system info: getting filesystems: open /proc/filesystems: no such file or directory
```
