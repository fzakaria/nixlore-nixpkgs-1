From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia cdi container's glibc confilects with host glibc
Date: Wed, 01 Jan 2025 01:06:13 +0000
Message-ID: <338511.c2566784161@nixpkgs.nixlore.dev>
In-Reply-To: <338511@nixpkgs.nixlore.dev>
References: <338511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338511#issuecomment-2566784161
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @colonelpanic8!

> For now, I've actually found that CDI is working (for my purposes) without all the nvidia-cdi-hook commands that it adds to /run/cdi/nvidia-container-toolkit.json, so I've amended the CDI generation so that it simply skips over those.

It depends on the use case, but being as generic as possible means doing all these operations as far as I can see.

> I guess I can't quite tell if the issue that is being mentioned here is the same as what I'm encountering either. Nothing is really making very much sense to me tbh.

Yeah, I think we have to dig a bit deeper to understand what is going on.

I see you are using nvidia-container-toolkit 1.17.3. Where did you get this version from? https://github.com/NixOS/nixpkgs/pull/367769?

You could try with the nvidia-container-toolkit currently in master (1.15.0-rc.3) and report back if you also see weird behaviors, it would be very useful.

> It seems like dynamic linking is obviously part of the problem here. Is there any way we could build the nvidia-container-toolkit binaries in a way that is totally statically linked?

I'm not so sure this problem has to do with dynamic linking. The error is "illegal instruction", what makes you think it is related to dynamic linking?

The nvidia-container-toolkit is a go program, so I expect to be possible to have it statically linked, but I doubt it will help in this case. There are different points to this:

1. nvidia-ctk cdi generate is the process that generates the /var/run/cdi/nvidia-container-toolkit.json contents based on the discovered hardware. This is a run of the binary itself.
2. This generated JSON file contains actions that invoke the nvidia container toolkit as you have mentioned --keep reading for details of **when** this happens.--

> I don't really know too much about what exactly is going on with CDI. I'm assuming that hooks like:
> ...
> Are executed INSIDE of the container?

It depends on the hook. You can find more information at https://github.com/opencontainers/runtime-spec/blob/v1.0.2/config.md#posix-platform-hooks.

In the example you have provided (`createContainer`), this hook is executed when the container namespace has been created, but before the container has started. Some things, such as `update-ldcache` are important tasks to be executed. If you run `docker run -it --device=nvidia.com/gpu=all ubuntu:latest`, the Ubuntu image knows nothing about `libcuda` and similar libraries that are mounted from the host when you forward your GPU's; it's common for these images to also have a ldcache.so already generated that contain an index of all the libraries present in the system.

This is the reason why the `update-ldcache` hook exists in the case you have pointed out. In the example I have provided, when the ubuntu container namespace is created (but before the container is started), we run `nvidia-cdi-hook update-ldcache` so that the container has its `/etc/ld.so.cache` refreshed with the new libcuda libraries that are coming from the host.

All this being said, I also don't understand why you are getting an illegal instruction exception with the information provided.
