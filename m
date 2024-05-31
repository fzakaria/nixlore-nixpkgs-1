From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: use mkIfs on the inner attributes
Date: Fri, 31 May 2024 10:34:22 +0000
Message-ID: <315921.c2141734411@nixpkgs.nixlore.dev>
In-Reply-To: <315921@nixpkgs.nixlore.dev>
References: <315921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315921#issuecomment-2141734411
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke evaluation and thus is blocking the `nixos-unstable` channel.  Simple test case:
```
$ nix eval -f. nixosTests.networking.networkd.routes.outPath
error: attribute 'metric' missing

       at nixos/modules/tasks/network-interfaces-systemd.nix:110:50:

          109|           MTUBytes = mkIf (route.options ? mtu) route.options.mtu;
          110|           Metric = mkIf (route.options ? metric) route.options.metric;
             |                                                  ^
          111|           PreferredSource = mkIf (route.options ? src) route.options.src;
(use '--show-trace' to show detailed location information)
```
