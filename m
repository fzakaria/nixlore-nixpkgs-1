From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Garbled video output after an update
Date: Wed, 21 Aug 2024 00:11:26 +0000
Message-ID: <334616.c2299971711@nixpkgs.nixlore.dev>
In-Reply-To: <334616@nixpkgs.nixlore.dev>
References: <334616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334616#issuecomment-2299971711
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe SDDM is still Xorg by default and I also believe that plasma5's default is also Xorg. I therefore wrongfully assumed we're using the wayland protocol but we actually need to look into the xorg config. You posted that though which is good.

The first thing I notice is

```Nix
  services.xserver.videoDrivers = [ "intel" "radeon" ];
```

Please unset this value and thereby use the default of `[ "modesetting" ]`.

I don't know the situation with Intel but, while your gen should still be supported, the `intel` DDX is legacy and the Arch Wiki generally recommends against it. Just use the `modesetting` DDX.

Next is that your Radeon PRO WX 3200 is Polaris which uses the AMDGPU kernel driver and is therefore unsupported by the legacy `radeon` DDX. You could use the `amdgpu` DDX but unless you know what niche setting only it allows you to set, you should be using modesetting for it aswell. I do so too on my AMDGPU.

Please try whether you can still repro this issue with the `modesetting` DDX.

Speaking of your AMDGPU: Your display(s) appear to be connected to the Intel GPU here as glxinfo exclusively shows its driver info, is that intended?
