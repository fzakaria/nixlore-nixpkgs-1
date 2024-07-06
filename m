From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Agree on a name for hardware.graphics
Date: Sat, 06 Jul 2024 18:02:41 +0000
Message-ID: <323675.c2211834553@nixpkgs.nixlore.dev>
In-Reply-To: <323675@nixpkgs.nixlore.dev>
References: <323675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323675#issuecomment-2211834553
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't comment on the previous two on-topic proposals though.

> `hardware.acceleration.api.vulkan.enable`
> `hardware.acceleration.drivers.nvidia.enable`

Opinion: a path longer than `hardware.${something}.vulkan.enable` would be unreasonable.

As a matter of fact, I'd be happy with `hardware.{cuda,vulkan,opengl}`&c if it were not for the confusing history of `hardware.opengl.enable` (actually, that might still work out)

As a thought experiment concerning the package set options: do you feel like `import <nixpkgs> { config = { hardware.cuda.enable = true; hardware.cuda.capabilities = [ "8.6" ]; }; }` reads as grammatical and meaningful? Compared to `{ accelerators.cuda.enable = true; }`?

> impure is a bit confusing: implies the existence of a pure option,

But there is one. As K900 had pointed out months ago, ROCm links a runtime driver but one with a stable uapi which "just works" regardless of versioning.

I agree this is probably not worth bringing to the users' attention.

> I don't like the term "accelerators" or "acceleration [APIs]". To know this term or connect it with configuring your GPU

The option will be discoverable via `man configuration.nix`, via the online manual, via google. Once found, it'll easily make sense.

> Before we discuss different names, I think it's good to first define how to measure their merit.

All that you said plus more global coherence and consistency. As I mentioned, I'd like the Nixpkgs' internals like the hooks and their APIs, the package set options, the NixOS options, the interfaces of wrappers (NixGL, nixglhost, etc; note: might be relevant even after the loader changes proposed by K900), and possibly the paths like `/run/opengl-driver` to "make sense" together, feel like parts of a single design.
