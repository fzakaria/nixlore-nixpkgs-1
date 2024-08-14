From: "moritzschaefer" <moritzschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio system not working after an system upgrade on my thinkpad x1yoga gen5
Date: Wed, 14 Aug 2024 18:26:15 +0000
Message-ID: <330685.c2289552002@nixpkgs.nixlore.dev>
In-Reply-To: <330685@nixpkgs.nixlore.dev>
References: <330685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330685#issuecomment-2289552002
X-GitHub-Login: moritzschaefer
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

Does this workaround need to be reverted or "doesn't it matter" once the fix is it?
