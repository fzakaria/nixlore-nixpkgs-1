From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: using tailscale vpn option fails
Date: Wed, 05 Jun 2024 09:52:45 +0000
Message-ID: <317223.c2149375621@nixpkgs.nixlore.dev>
In-Reply-To: <317223@nixpkgs.nixlore.dev>
References: <317223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317223#issuecomment-2149375621
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This can be fixed with
> 
> ```nix
> systemd.services.k3s.path = [ pkgs.tailscale ];
> ```

I think this is more or less expected, right?

To fix it, we could have a new option in the k3s module to enable tailscale, but I'm not sure if it's worth it.



> The only way I was able to fix it was to add the `bash` package to the [`k3sRuntimeDeps`](https://github.com/NixOS/nixpkgs/blob/8be0d8a1ed4f96d99b09aa616e2afd47acc3da89/pkgs/applications/networking/cluster/k3s/builder.nix#L266). Afterwards everything worked as expected.

In this case I think we can just add `bash` to that list by default.

WDYT @eunak @Mic92 ?
