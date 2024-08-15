From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: homepage-dashboard: Failed to update prerender cache
Date: Thu, 15 Aug 2024 15:00:59 +0000
Message-ID: <328621.c2291474875@nixpkgs.nixlore.dev>
In-Reply-To: <328621@nixpkgs.nixlore.dev>
References: <328621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328621#issuecomment-2291474875
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I can't seem to repro, but I have just noticed that you're on quite an old version of homepage-dashboard there.

Would you be able to try out the later version by using an overlay or similar? You can set the package with `services.homepage-dashboard.package`.

For me, this is achieved in my flake by [overlaying `unstable`](https://github.com/jnsgruk/nixos-config/blob/0f4df26871c1cacc5d9c24cdd46e495c808f6639/overlays/default.nix#L29) then [specifying the package](https://github.com/jnsgruk/nixos-config/blob/0f4df26871c1cacc5d9c24cdd46e495c808f6639/host/common/services/homepage/default.nix#L16).
