From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use containers for NixOS tests?
Date: Thu, 31 Oct 2024 21:36:53 +0000
Message-ID: <350899.c2450855405@nixpkgs.nixlore.dev>
In-Reply-To: <350899@nixpkgs.nixlore.dev>
References: <350899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350899#issuecomment-2450855405
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same thought occur to me today. I recently built out some Systemd containers of my own for testing Ansible in a more "normal" environment:

https://hub.docker.com/r/heywoodlh/systemd
https://github.com/heywoodlh/dockerfiles/tree/master/systemd

(Which, was mostly me tweaking https://github.com/AkihiroSuda/containerized-systemd)

[Docker's documentation on Base Images](https://docs.docker.com/build/building/base-images/#create-a-full-image-using-tar) provides the following example snippet for using `debootstrap` to import an Ubuntu root filesystem into the Docker daemon:

```
sudo debootstrap focal focal > /dev/null
sudo tar -C focal -c . | docker import - focal
```

Is there an alternative for NixOS to generate a tar file of a NixOS filesystem to import?
