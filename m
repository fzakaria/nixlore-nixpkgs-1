From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests: init cosmic modules
Date: Mon, 07 Apr 2025 09:28:01 +0000
Message-ID: <396506.c2782683113@nixpkgs.nixlore.dev>
In-Reply-To: <396506@nixpkgs.nixlore.dev>
References: <396506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396506#issuecomment-2782683113
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://logs.ofborg.org/?key=nixos/nixpkgs.396506&attempt_id=ffb5dfd1-0f5a-41aa-b80c-efcebdf17310
> 
> Test on aarch64-linux fails.

Yeah, that's because of this:

```
(finished: sending keys 'foobar\n', in 1.42 seconds)
machine: waiting for success: pgrep --uid 1000 --full 'cosmic-panel-button com.system76.CosmicWorkspaces'
machine # [  440.031975] cosmic-session[1045]: Starting cosmic-session
machine # [  440.435153] cosmic-greeter[1025]: 2025-04-06T08:41:55.448357Z  WARN cosmic_comp::backend::kms: Failed to add device /dev/dri/card0: Failed to optain file descriptor for drm device: /dev/dri/card0
machine # [  440.110290] cosmic-session[1045]: starting process ' COSMIC_SESSION_SOCK=12 cosmic-comp '
machine # [  440.503429] cosmic-greeter[1025]: Caused by:
machine # [  440.531943] cosmic-greeter[1025]:     Failed to open device: Resource temporarily unavailable (os error 11)
machine # [  440.181858] cosmic-session[1045]: 2025-04-06T08:41:55.217633Z  INFO cosmic_session: Starting cosmic-session
machine # [  440.209682] cosmic-session[1045]: 2025-04-06T08:41:55.342603Z  INFO launch_pad: starting process ' COSMIC_SESSION_SOCK=12 cosmic-comp '
machine # [  440.603766] .cosmic-comp-wrapped[1025]: Failed to add device /dev/dri/card0: Failed to optain file descriptor for drm device: /dev/dri/card0
machine # 
machine # Caused by:
machine #     Failed to open device: Resource temporarily unavailable (os error 11)
```

It fails locally for me on my RK3588 and M4 devices too. I tried adding the following options and yet I still get a missing `/dev/dri/cardX` error:

```
    virtualisation.graphics = true;
    virtualisation.qemu.options = [
      "-device virtio-gpu-pci"
    ];
```

I'm not a QEMU expert so not sure how I should enable 3d-accel.
