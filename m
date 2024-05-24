From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia-container-toolkit: enable CDI in docker settings
Date: Fri, 24 May 2024 18:01:17 +0000
Message-ID: <306337.c2130098276@nixpkgs.nixlore.dev>
In-Reply-To: <306337@nixpkgs.nixlore.dev>
References: <306337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306337#issuecomment-2130098276
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, you can check what parameter you can pass to `nvidia.com/gpu=` with:

```
$ jq '.devices[].name' /var/run/cdi/nvidia-container-toolkit.json
"0"
"1"
"all"
```

In this example, it would be valid to do `docker run --device=nvidia.com/gpu=0`, `docker run --device=nvidia.com/gpu=1` or `docker run --device=nvidia.com/gpu=all`.
