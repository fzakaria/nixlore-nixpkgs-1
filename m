From: "StayBlue" <StayBlue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Second monitor stops working after nvidia update
Date: Wed, 03 Jul 2024 20:07:44 +0000
Message-ID: <324252.c2207146780@nixpkgs.nixlore.dev>
In-Reply-To: <324252@nixpkgs.nixlore.dev>
References: <324252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324252#issuecomment-2207146780
X-GitHub-Login: StayBlue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Possibly related issue:
> > > 
> > > * [Nvidia disable Open GPU doesn't seem to work on latest Nvidia package (555.58) #323886](https://github.com/NixOS/nixpkgs/issues/323886)
> > 
> > 
> > You can try adding `nvidia.NVreg_EnableGpuFirmware=0` to your `kernel.kernelParams` to disable the GSP firmware.
> 
> Same issue, I tried this:
> 
> ```nix
>   kernel.kernelParams = [
>     "nvidia.NVreg_EnableGpuFirmware=0"
>   ];
> ```

I don't know if what you did or what I did makes any difference, but this is what I did in my configuration to disable GSP:
```nix
boot.kernelParams = ["NVreg_EnableGpuFirmware=0"];
```

You can look at the linked issue to see how I verified whether GSP is enabled or not.
