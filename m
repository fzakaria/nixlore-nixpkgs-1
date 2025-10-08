From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Wed, 08 Oct 2025 10:58:11 +0000
Message-ID: <380731.c3380970748@nixpkgs.nixlore.dev>
In-Reply-To: <380731@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#issuecomment-3380970748
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The documentation of the [`virtualisation.podman.dockerSocket.enable`](https://search.nixos.org/options?channel=unstable&query=virtualisation.podman) option states
> 
> > Users must be in the `podman` group in order to connect. As with Docker, members of this group can gain root access.

Should be reading the documentation more 😂 
Then something like 
```nix
SupplementaryGroups = 
  lib.optionals config.virtualisation.docker.enable [ "docker" ] ++
  lib.optionals (config.virtualisation.podman.enable && config.virtualisation.podman.dockerSocket.enable) [ "podman" ];
```

I am not sure how it will behave if the list is empty. @hatch01 maybe you can test it?
P.S. the snippet above isn't tested in production! tweaks may be needed!
