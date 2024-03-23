From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation.containers.cdi.dynamic.nvidia: EGL broken
Date: Sat, 23 Mar 2024 21:53:31 +0000
Message-ID: <297537.c2016612446@nixpkgs.nixlore.dev>
In-Reply-To: <297537@nixpkgs.nixlore.dev>
References: <297537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297537#issuecomment-2016612446
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge what kind of container are you running? I'm worried that in the case where the container is built using nix, everything works when we mount the paths under `/run/opengl-driver/share/*` since the software running in the container is already configured to look for stuff in `/run/opengl-driver`. But perhaps in the case where the host is nixos and the container is something else (like ubuntu), that software may end up looking in `/usr/share` and will not find what has been shared from the host. It seems that `XDG_DATA_DIRS` from the host would need to be shared with the container.
