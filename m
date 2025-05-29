From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mangohud: missing libX11.so
Date: Thu, 29 May 2025 05:42:28 +0000
Message-ID: <411956.c2918360015@nixpkgs.nixlore.dev>
In-Reply-To: <411956@nixpkgs.nixlore.dev>
References: <411956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411956#issuecomment-2918360015
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, In a conventional distro, you'd be forced to have one version of `libX11.so` installed and everything would just use that. The flexibility of Nix is what makes this a potential issue.

I think it might be better to extend `hardcode-dependencies.patch` to also include `libX11`, and `libGL`. That way mangohud would still pickup the dependencies if you enabled it through the vulkan layer with `MANGOHUD=1`.
