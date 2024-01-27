From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: 1.9.0 -> 1.15.0-rc.3
Date: Sat, 27 Jan 2024 00:39:03 +0000
Message-ID: <278969.c1912873301@nixpkgs.nixlore.dev>
In-Reply-To: <278969@nixpkgs.nixlore.dev>
References: <278969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278969#issuecomment-1912873301
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For podman you can apply this patch to the generated file at /etc/cdi/nvidia.yaml:
```diff
10,15c10
<   - args:
<     - nvidia-ctk
<     - hook
<     - update-ldcache
<     - --folder
<     - /run/opengl-driver/lib
---
>   - args: []
```
This will prevent some containers from finding the mounted libcuda & friends libraries if they have an ldcache already present, since it will not be refreshed.

I'll open a PR for CDI tomorrow with a proposal. I think it's good to have:

1. A way for users to provide static CDI specs, that will, essentially, write the provided contents to /etc/cdi. The advantage in this case, as opposed to just setting `environment.etc` directly is that the JSON is ensured to be syntactically valid.

2. A systemd service that, if enabled, calls `nvidia-ctk cdi generate` and performs the needed patches on the generated JSON, and then, writes it to `/var/run/cdi`.

But I think, as things are at this moment, we need to keep the `update-ldcache` hook.
