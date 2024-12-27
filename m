From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Swapspace option not properly configured out of box?
Date: Fri, 27 Dec 2024 06:07:25 +0000
Message-ID: <368492.c2563357719@nixpkgs.nixlore.dev>
In-Reply-To: <368492@nixpkgs.nixlore.dev>
References: <368492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368492#issuecomment-2563357719
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

swapspace needs to know the configuration file. so for now you can pass the generated config file to swapspace.

```
$ systemctl status swapspace.service
● swapspace.service - Swapspace, a dynamic swap space manager
     Loaded: loaded (/etc/systemd/system/swapspace.service; enabled; preset: ignored)
    Drop-In: /nix/store/m4xyzg4796qdilh66wncv82vk626gj7m-system-units/swapspace.service.d
             └─overrides.conf
     Active: active (running) since Thu 2024-12-26 15:11:24 IST; 20h ago
 Invocation: 573e8503e7b14e0ea0d11e7c405e05af
       Docs: man:swapspace(8)
   Main PID: 1155697 (swapspace)
         IP: 0B in, 0B out
         IO: 160K read, 40K written
      Tasks: 1 (limit: 18852)
     Memory: 160K (peak: 1.5M swap: 40K swap peak: 40K)
        CPU: 17.234s
     CGroup: /system.slice/swapspace.service
             └─1155697 /nix/store/sagyf11l27503hidpz6vy0iwgqwgis0n-swapspace-1.18.1/bin/swapspace -c /nix/store/74ijqs40fz19f89341lm4dwjqvk3hapy-swapspace.conf -P -v
```

from above, `swapspace -c /nix/store/74ijqs40fz19f89341lm4dwjqvk3hapy-swapspace.conf`

I will add a wrapper in the meanwhile, as `services.swapspace.installWrapper = true; # default`.
