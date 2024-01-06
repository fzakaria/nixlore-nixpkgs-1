From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ryzen_smu: init at 0.1.5, ryzen_monitor_ng: init at 2.0.5
Date: Sat, 06 Jan 2024 02:27:54 +0000
Message-ID: <271342.c1879503380@nixpkgs.nixlore.dev>
In-Reply-To: <271342@nixpkgs.nixlore.dev>
References: <271342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271342#issuecomment-1879503380
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nixos.wiki/wiki/Linux_Kernel

As a kernel package,  `ryzen_smu` actually has many packages in nixpkgs, one for each kernel. The "default" package is the one associated with your kernel. I can't see a way to automatically select the `ryzen_smu` package that matches your kernel, or a good way to explain to users how to make sure their package is using the correct kernel.

I did try 
```
    package = mkPackageOption pkgs.boot.kernelPackages "ryzen_smu" {
      pkgsText = "pkgs.boot.kernelPackages";
    };
```

but got an error that `kernelPackages` didn't exist. I also tried 

```
    package = mkPackageOption pkgs.linuxPackages "ryzen_smu" {
      pkgsText = "pkgs.linuxPackages";
    };
```

I thought that might work, because `linuxPackages` is more clearly a package set than `boot.kernelPackages`. The error now was that it targeted the wrong kernel version. For my machine, I could get it to work with `linuxPackages_latest` but that is clearly not a general solution.

I think the best way forward is that anyone wanting to use a different `ryzen_smu` package should be directed to the nixos wiki, which explains how to replace kernel modules with out-of-tree packages. 

Open to other solutions, but for now I don't have time to force this to work.
