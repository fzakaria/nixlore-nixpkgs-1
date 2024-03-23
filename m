From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation.containers.cdi.dynamic.nvidia: EGL broken
Date: Sat, 23 Mar 2024 11:00:54 +0000
Message-ID: <297537.c2016451146@nixpkgs.nixlore.dev>
In-Reply-To: <297537@nixpkgs.nixlore.dev>
References: <297537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297537#issuecomment-2016451146
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is the CDI output I get when using XDG_DATA_DIRS that includes /run/openl-driver/share:

Thanks @jmbaur. I assume this works with the change you plan to submit to nvidia-container-toolkit, right?

> I'm pretty sure we do do that for libglvnd somehow, but I'd need to search for the concrete rreferences

Wouldn't this be a matter of setting `serviceConfig.Environment = "XDG_DATA_DIRS=/run/opengl-driver/share";` on the unit that calls the CDI generator?
