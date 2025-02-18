From: "arakan94" <arakan94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.nvidia-container-toolkit.enable works not as intended
Date: Tue, 18 Feb 2025 10:18:19 +0000
Message-ID: <363505.c2665190781@nixpkgs.nixlore.dev>
In-Reply-To: <363505@nixpkgs.nixlore.dev>
References: <363505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363505#issuecomment-2665190781
X-GitHub-Login: arakan94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to run it with
```
--device nvidia.com/gpu=all
```

`--gpus all` is the old nvidia runtime..

And if you want to use docker compose, use this
```
deploy:
  resources:
    reservations:
      devices:
        - driver: cdi
          device_ids:
            - nvidia.com/gpu=all
          capabilities:
            - all
```
