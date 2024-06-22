From: "jl1990" <jl1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-podman: contaminates PATH with a fake "docker" executable; breaks docker-compose
Date: Sat, 22 Jun 2024 17:40:25 +0000
Message-ID: <293857.c2184124916@nixpkgs.nixlore.dev>
In-Reply-To: <293857@nixpkgs.nixlore.dev>
References: <293857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293857#issuecomment-2184124916
X-GitHub-Login: jl1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Not sure what can be the issue...
> 
> The issue here is that you are calling the wrapper docker (the docker that is not docker). Your configuration is likely correct but you have to call the real docker CLI by using its full path on /nix until we fix this issue.

Yes, I think this is what I posted in my last response right?

```
➜  mysystem git:(main) ✗ /nix/store/5r352v296svf9phfad6ga6qxn7m5kbmg-docker-25.0.5/bin/docker run --device=nvidia.com/gpu=all --rm ubuntu:latest nvidia-smi
docker: Error response from daemon: could not select device driver "cdi" with capabilities: [].
```

It doesn't work for me neither.
