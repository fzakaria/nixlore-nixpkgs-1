From: "Lokito23" <Lokito23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ciscoPacketTracer8: Broken symlink while trying to build
Date: Sat, 08 Feb 2025 14:21:37 +0000
Message-ID: <380374.c2645735012@nixpkgs.nixlore.dev>
In-Reply-To: <380374@nixpkgs.nixlore.dev>
References: <380374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380374#issuecomment-2645735012
X-GitHub-Login: Lokito23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [#380309](https://github.com/NixOS/nixpkgs/pull/380309) fixes this
> 
> Until that's merged, you can include that PR in your flake, or use this workaround:
> 
>   environment.systemPackages = with pkgs; [
>     (ciscoPacketTracer8.overrideAttrs {
>       dontCheckForBrokenSymlinks = true;
>      })
>   ];

Can confirm the workaround works, unsure about if adding the PR would (I don't know how to add the PR to the flake).
