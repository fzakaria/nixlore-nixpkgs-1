From: "chmanie" <chmanie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia container toolkit does not work on Docker but works in Podman
Date: Thu, 05 Sep 2024 13:51:04 +0000
Message-ID: <337873.c2331740847@nixpkgs.nixlore.dev>
In-Reply-To: <337873@nixpkgs.nixlore.dev>
References: <337873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337873#issuecomment-2331740847
X-GitHub-Login: chmanie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried now `docker_25`, `docker_26` and `docker_27` (default in `unstable`), getting the same result:
```
docker: Error response from daemon: could not select device driver "cdi" with capabilities: [].
```

For completeness, here's my docker config:

```nix
  virtualisation.docker = {
    enable = true;
    package = pkgs.docker_25;
    rootless = {
      enable = true;
      setSocketVariable = true;
    };
    autoPrune = {
      enable = true;
    };
    storageDriver = "btrfs";
  };
```

My user is in the `docker` group.

~~Could it have to with running in `rootless` mode?~~ EDIT: tried w/o rootless, yielding the same result.
