From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation.containers.cdi.dynamic.nvidia: EGL broken
Date: Sat, 23 Mar 2024 22:12:23 +0000
Message-ID: <297537.c2016616049@nixpkgs.nixlore.dev>
In-Reply-To: <297537@nixpkgs.nixlore.dev>
References: <297537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297537#issuecomment-2016616049
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what kind of container are you running? ... perhaps in the case where the host is nixos and the container is something else (like ubuntu)

Yes, there are two layers to the issue:

1. Currently, EGL is "broken" even in containers based on images produced by nixpkgs' `dockerTools`: I think it's because the current implementation of `virtualisation.containers.cdi` fails to mount the full closure into the container (including the store path with the jsons); already tracking in https://github.com/NixOS/nixpkgs/issues/290609
2. Then there's supporting the FHS images, for which we need to remap parts of `driverLink` to the locations expected by FHS distributions. Your PR hopefully addresses this
