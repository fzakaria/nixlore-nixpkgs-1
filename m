From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unl0kr: add settings to the unl0kr module
Date: Fri, 06 Sep 2024 21:08:12 +0000
Message-ID: <339787.c2334813109@nixpkgs.nixlore.dev>
In-Reply-To: <339787@nixpkgs.nixlore.dev>
References: <339787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339787#issuecomment-2334813109
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Don't merge this yet, I have to make sure certain modules are loaded for the correct operation of unl0kr
> 
> I noticed I had to add evdev for unl0kr in initrd (iirc it is listed as a dependency in the project's readme), but also hid_multitouch, i2c_hid_acpi and intel_lpss_pci for touchscreen support.
> 
> On my device, touchscreen is apparently connected over i2c, and that was the bare minimum I needed to get touch working (both drivers and actually powering up the i2c devices). I believe these are rather dependent on how touchscreen is wired up on a particular device, and it may be different for other hardware. I found https://www.kernelconfig.io/index.html very useful for figuring out what is loaded and why when I set my unl0kr up, though.
> 
> > any drawbacks of boot.initrd.availableKernelModules compared to boot.initrd.kernelModules?
> 
> As far as I understand, `boot.initrd.availableKernelModules` should just add the modules to the initrd image, but `boot.initrd.kernelModules` will add them _and_ load them on startup. In practice, they are functionally the same, as modules will be loaded if they are available and required in my experience.

My concern is that there could be a complaint about bloat because maybe only one of them is needed
