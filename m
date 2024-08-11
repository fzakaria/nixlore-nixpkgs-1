From: "leoperegrino" <leoperegrino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nvidia-container-runtime` fails to run containers with the `-it` flag
Date: Sun, 11 Aug 2024 21:14:59 +0000
Message-ID: <322400.c2282891939@nixpkgs.nixlore.dev>
In-Reply-To: <322400@nixpkgs.nixlore.dev>
References: <322400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322400#issuecomment-2282891939
X-GitHub-Login: leoperegrino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@geekodour Thank you for the reply. The only way I managed to run with `docker compose` was with the following options:

```nix
virtualisation.docker.enableNvidia = true;
hardware.graphics.enable32Bits = true;
```

and **removing** `runtime: nvidia` from the `docker-compose.yaml` snippet I posted in my last comment.

Though I could use the non-deprecated option `hardware.nvidia-container-toolkit.enable` and run it with a `docker run` script like this:

```sh
# insert your other cli options as needed
exec docker run \
    --detach \
    --device=nvidia.com/gpu=all \
    --name jellyfin \
    --restart unless-stopped \
    --env NVIDIA_VISIBLE_DEVICES=all \
    lscr.io/linuxserver/jellyfin
```

it is not very ideal to have it outside of the compose project I manage with lots of other integrated services.

Until `nvidia-container-toolkit` is not able to support this use case of docker compose, I'll unfortunately keep the deprecated `enableNvidia` option.
