From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation.containers.cdi.dynamic.nvidia: EGL broken
Date: Fri, 22 Mar 2024 18:19:46 +0000
Message-ID: <297537.c2015666021@nixpkgs.nixlore.dev>
In-Reply-To: <297537@nixpkgs.nixlore.dev>
References: <297537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297537#issuecomment-2015666021
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll submit a patch to nvidia that should fix this. It seems like the nvidia tooling should be using XDG_DATA_DIRS instead of hardcoding /usr/share. On the nixos side though, we should be adding `/run/opengl-driver/share` to XDG_DATA_DIRS.
