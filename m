From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [24.05] virtualbox: 7.0.18 -> 7.0.22
Date: Sat, 26 Oct 2024 19:14:27 +0000
Message-ID: <351261.c2439699163@nixpkgs.nixlore.dev>
In-Reply-To: <351261@nixpkgs.nixlore.dev>
References: <351261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351261#issuecomment-2439699163
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 351261` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 4 packages marked as broken and skipped:
> 
> 
> 7 packages failed to build:
> 
>     * linuxPackages_5_15_hardened.virtualbox (linuxKernel.packages.linux_5_15_hardened.virtualbox)
>
>     * linuxPackages_5_15_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_5_15_hardened.virtualboxGuestAdditions)
>
>     * linuxPackages_6_1_hardened.virtualbox (linuxKernel.packages.linux_6_1_hardened.virtualbox)
>
>     * linuxPackages_6_1_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_6_1_hardened.virtualboxGuestAdditions)
>
>     * linuxPackages_hardened.virtualbox (linuxPackages_6_6_hardened.virtualbox)
>
>     * linuxPackages_hardened.virtualboxGuestAdditions (linuxPackages_6_6_hardened.virtualboxGuestAdditions)

The above are already broken.

>     * virtualboxKvm

Regression!

```
$ nix-build -A virtualboxKvm

these 2 derivations will be built:
  /nix/store/rzgjh2hfqw3w1i2xlfbq77mbizlhzdji-virtualbox-7.0.22-kvm-dev-20240828.patch.drv
  /nix/store/3330f3ccsy63pphadn40g3f2djdawblg-virtualbox-7.0.22.drv
building '/nix/store/rzgjh2hfqw3w1i2xlfbq77mbizlhzdji-virtualbox-7.0.22-kvm-dev-20240828.patch.drv'...

trying https://github.com/cyberus-technology/virtualbox-kvm/releases/download/dev-20240828/kvm-backend-7.0.22-dev-20240828.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     9    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (56) The requested URL returned error: 404
error: cannot download virtualbox-7.0.22-kvm-dev-20240828.patch from any mirror
error: builder for '/nix/store/rzgjh2hfqw3w1i2xlfbq77mbizlhzdji-virtualbox-7.0.22-kvm-dev-20240828.patch.drv' failed with exit code 1;
```
