From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: crowdsec: SIGILL illegal instruction on aarch64-linux
Date: Thu, 23 Jan 2025 11:31:54 +0000
Message-ID: <375943.c2609573806@nixpkgs.nixlore.dev>
In-Reply-To: <375943@nixpkgs.nixlore.dev>
References: <375943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375943#issuecomment-2609573806
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm.

I was able to reproduce your crash on my aarch64 machine.


Have you confirmed this isn't an upstream issue? Turns out many other repos don't have an aarch64 release, even openwrt which is very surprising.

There's no aarch64 release on the GH Releases page but if you have docker/podman could you try run their container? It should select their aarch64 image

`crowdsecurity/crowdsec:v1.6.4`
https://hub.docker.com/r/crowdsecurity/crowdsec/tags
(Or maybe clone the crowdsec git repo and follow their contributing instructions to build the project)

If that one runs as expected then it'll be an issue with our build process
