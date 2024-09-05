From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia container toolkit does not work on Docker but works in Podman
Date: Thu, 05 Sep 2024 16:42:24 +0000
Message-ID: <337873.c2332195069@nixpkgs.nixlore.dev>
In-Reply-To: <337873@nixpkgs.nixlore.dev>
References: <337873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337873#issuecomment-2332195069
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chmanie I'm a bit lost here, everything looks good. It's actually **very** similar to the one that gets generated in my system. We also have the same Docker version. Can you check that your Docker configuration has the following in the configuration:

```
{
  ...
  "features": {
    "cdi": true
  },
  ...
}
```

This setting should have been added automatically by NixOS when you set `hardware.nvidia-container-toolkit.enable = true;`, given you have Docker >= 25. You can check so by running `cat $(ps aux | grep dockerd | gawk 'match($0, /config-file=(.*)/, a) {print a[1]}')`.

A last check would be running `docker system info`.
