From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pretalx: nginx.enable causes error "HTTP 403: CSRF" on all login attempts under /<eventname>/login/
Date: Sun, 08 Jun 2025 22:02:16 +0000
Message-ID: <414776.c2954295936@nixpkgs.nixlore.dev>
In-Reply-To: <414776@nixpkgs.nixlore.dev>
References: <414776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414776#issuecomment-2954295936
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The proxy protocol sounds interesting but I can't test it right now. It seems that this requires significant changes to my reverse proxy config. I think I will stick with my workaround for now.

It doesn't really. Presumable if the first proxy is haproxy, you can just set it on the backend. For nginx you would need to open another port and on that you can listen on proxy protocol. Then you need to add an IP allow list to the nginx and add a correction for the x-real-ip header, see https://gitea.c3d2.de/c3d2/nix-config/src/branch/master/modules/nginx.nix#L15-L22
