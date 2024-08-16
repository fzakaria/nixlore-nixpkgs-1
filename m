From: "CesarGallego" <CesarGallego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio system not working after an system upgrade on my thinkpad x1yoga gen5
Date: Fri, 16 Aug 2024 15:59:48 +0000
Message-ID: <330685.c2293764482@nixpkgs.nixlore.dev>
In-Reply-To: <330685@nixpkgs.nixlore.dev>
References: <330685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330685#issuecomment-2293764482
X-GitHub-Login: CesarGallego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had the same problem and fixed it as [explained here](https://discourse.nixos.org/t/intel-tiger-lake-pro-audio-no-audio/40592?u=yajo) by adding:
> 
> ```nix
> {
>   boot.extraModprobeConfig =''
>     options snd-hda-intel dmic_detect=0
>   '';
> }
> ```
> 
> Maybe nixos-generate-config should detect this and add the patches or modprobe config to fix it?

This work for me. 
Thank you for your work.
