From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-container: add support for --private-users
Date: Wed, 12 Feb 2025 13:34:39 +0000
Message-ID: <362210.c2653731455@nixpkgs.nixlore.dev>
In-Reply-To: <362210@nixpkgs.nixlore.dev>
References: <362210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362210#issuecomment-2653731455
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@0x5a4 updated the PR to include
```nix
allowedDevices = cfg.allowedDevices ++ [ { node = "/dev/net/tun"; modifier = "rwm"; } ];
```
when necessary to avoid the error (not using `enableTun` since `CAP_NET_ADMIN` is not actually needed).
