From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: 1.9.0 -> 1.15.0-rc.3
Date: Fri, 26 Jan 2024 23:09:13 +0000
Message-ID: <278969.c1912812106@nixpkgs.nixlore.dev>
In-Reply-To: <278969@nixpkgs.nixlore.dev>
References: <278969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278969#issuecomment-1912812106
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     3. For podman you can apply this patch to the generated file at `/etc/cdi/nvidia.yaml`:
>
>
> ```diff
> 10,15c10
> <   - args:
> <     - nvidia-ctk
> <     - hook
> <     - update-ldcache
> <     - --folder
> <     - /run/opengl-driver/lib
> ---
> >   - args: []
> ```
What does doing this modification solve? Is there some error that occurs later on when spawning containers?

>     4. Docker with CDI seems broken for me ATM with the following somewhat confusing error:
Docker versions < 25 do not support CDI at all. You will need the correct version of docker and you will also need to start the daemon with `--experimental`. CLI usage for CDI with docker should be the same as podman (don't need `--runtime`, just `--device=nvidia.com/gpu=all`.
