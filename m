From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Agree on a name for hardware.graphics
Date: Mon, 01 Jul 2024 21:42:53 +0000
Message-ID: <323675.c2201123132@nixpkgs.nixlore.dev>
In-Reply-To: <323675@nixpkgs.nixlore.dev>
References: <323675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323675#issuecomment-2201123132
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now onto the hardest problem in all computer science: Naming.

Before we discuss different names, I think it's good to first define how to measure their merit.  
I think a good benchmark for naming NixOS options is whether a non-technical user would be able to discover the relevant option via text search or, reversely, how tech-savy they would need to be in order to know the correct terms to be able to find the desired option.

I believe that the term "drivers" to be perfectly understandable by non-technical people and even the mainstream to a degree. Hardware drivers is not a new concept or term that we'd need to teach to the current "target audience" of NixOS.  
If a NixOS user searches for "nvidia drivers" or "nvidia", they should trivially be able to discover e.g. `hardware.acceleration.drivers.nvidia.enable`.

I don't like the term "accelerators" or "acceleration [APIs]". To know this term or connect it with configuring your GPU, you must have a bit of experience in the field of accelerated computing. As a recent CS graduate myself, this isn't something I'd expect my fellow graduates to know. While they will have at least made contact with accelerated compute and likely heard of OpenGL and/or CUDA, most will likely not connect this term with it.

There are two saving graces here however:

- You're unlikely to need to configure this unless you have experience with accelerated computing; it's more something for advanced users of whom you can expect to learn these terms
- The individual APIs have names which are quite well known. Eventhough a Linux gamer won't think to search for "acceleration api", they will likely know to search for "vulkan" and would therefore be able to discover e.g. `hardware.acceleration.api.vulkan.enable`.

I also simply do not think there is a better term.

I concur with @K900's opinion on the `impure` prefix.

***

One could do away with the term "driver" entirely here by calling userspace drivers acceleration API implementations instead. This way we wouldn't cause any confusion around whether we're talking about whether the "driver" is a kernel driver or userspace library.  
I don't think this is worth pursuing though because referring to accel API implementations as "drivers" is quite common. Namespacing both API and implementation/driver config under e.g. `hardware.acceleration.{driver,api}` should make it clear enough.
