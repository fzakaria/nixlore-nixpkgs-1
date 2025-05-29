From: "xav-ie" <xav-ie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obs-studio: not available on darwin platform
Date: Thu, 29 May 2025 18:35:10 +0000
Message-ID: <411190.c2920245758@nixpkgs.nixlore.dev>
In-Reply-To: <411190@nixpkgs.nixlore.dev>
References: <411190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411190#issuecomment-2920245758
X-GitHub-Login: xav-ie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not expert, but I think this is mainly because of the many deps that are linux specific right now. One thing you could do when you encounter this in the future is to try this:
```nix
obs-studio.overrideAttrs (oldAttrs: {
    meta = oldAttrs.meta // {
    platforms = pkgs.lib.platforms.darwin;
  };
})
```

This just tells nix, please just give this package support for building, and it will proceed to build from source. This happens more often than you would think for many packages. Unfortunately, it seems like OBS derivation depends on at least one other linux-only package right now. Because building now yields this error:
```
 error: Package ‘v4l-utils-1.24.1’ in /nix/store/p893dkrzm5rxvhnqh092prgi1a7dzmcy-source/pkgs/os-specific/linux/v4l-utils/default.nix:78 is not available on the requested hostPlatform:
```

v4l-utils (video-4-linux-utils), is clearly a linux-only package. I am not sure where to go from here. In the meantime, you can install one of two ways:
1. depend on homebrew like this:
https://github.com/wimpysworld/nix-config/blob/e57e1670ca5d8b1a2175d14af7f5b70a6edc9234/darwin/_mixins/desktop/apps/obs-studio/default.nix#L3

2. Fetch and unpack the latest binary yourself like this:
https://github.com/r17x/universe/blob/2c467d0c5c7666304aa9f87a3148b1eb09d8eac2/nix/overlays/mac-pkgs/obs-studio.nix#L38

I will probably go for the cask method for now, but there needs to be some core changes to how this is built to support mac. 

---

You can see the current derivation it is using to build like this:
`nix edit nixpkgs#obs-studio`
In here, you will see one of the build inputs is `libv4l`. Maybe that can be optionally included?
Before proceeding further, we should check and see how obs builds its macos distribution. Thankfully, they have a CI!!!

https://github.com/obsproject/obs-studio/blob/9bd4514b45a8150328190cd6bc3d2dbf00ebfd3b/.github/workflows/build-project.yaml#L60

Next steps would be to try and port this to the derivation I think? A CI script is super helpful here and way better head start than trying to read build instructions that might not cover everything.
