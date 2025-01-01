From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia cdi container's glibc confilects with host glibc
Date: Wed, 01 Jan 2025 23:06:34 +0000
Message-ID: <338511.c2567175475@nixpkgs.nixlore.dev>
In-Reply-To: <338511@nixpkgs.nixlore.dev>
References: <338511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338511#issuecomment-2567175475
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colonelpanic8,

I have created https://github.com/ereslibre/container-image-in-a-flake to have something common to discuss in case it helps to refer to the same container image.

> @ereslibre do you have any tips about the best way to approach debugging cdi hooks in a way where you get a bit more control of things?

I'd try to go with podman, something along the lines:

- `podman create --name hello-world --device=nvidia.com/gpu=all localhost/hello-world:latest`
- `podman unshare bash`
- `podman mount hello-world`: get the output and inspect it normally, e.g.:

```
❯ podman mount hello-world
/home/ereslibre/.local/share/containers/storage/overlay/ae49e7b1c77cb7ce98ba8ab4a4b584f2f3aa9e65f5bdb398d703901f2b66528e/merged

❯ ls /home/ereslibre/.local/share/containers/storage/overlay/ae49e7b1c77cb7ce98ba8ab4a4b584f2f3aa9e65f5bdb398d703901f2b66528e/merged
bin  lib  libexec  nix  share
```

From there you can reproduce calling to the hooks that are configured in the CDI JSON.

> I guess an obvious step that I should probably take here is to see if I still see the issue if I use a more "normal" container image.

Please, confirm this, because if a more common container image works fine for you, I think we should open a new issue specific to NixOS container images not working as expected with nvidia-container-toolkit on a NixOS host.

The fact that NixOS is so different (it doesn't have ld.so.cache or a similar mechanism) would explain why this is not working for you. I think we should explore how to fix this in a dedicated issue.
