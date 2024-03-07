From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-podman: contaminates PATH with a fake "docker" executable; breaks docker-compose
Date: Thu, 07 Mar 2024 09:13:57 +0000
Message-ID: <293857.c1983052052@nixpkgs.nixlore.dev>
In-Reply-To: <293857@nixpkgs.nixlore.dev>
References: <293857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293857#issuecomment-1983052052
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe we can get rid of all of them on NixOS

Note that `nvidia-container-toolkit` is part of nixpkgs, it may be used outside NixOS. We should maybe split the outputs (install `nvidia-ctk` in the default output, `docker` and others in the other). How do we ensure there weren't any (possibly relative) references to `${nvidia-container-toolkit}/bin/docker` to be broken by the renaming?
