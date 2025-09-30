From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rke2: add auto-deploying capabilities
Date: Tue, 30 Sep 2025 23:51:27 +0000
Message-ID: <401080.r3287064517@nixpkgs.nixlore.dev>
In-Reply-To: <401080@nixpkgs.nixlore.dev>
References: <401080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401080#pullrequestreview-3287064517
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't a proper review, but looking through this I noticed a lot of it (and the RKE2 module in general) seems to be very similar to the K3s module, which makes sense considering RKE2 itself is more or less K3s with different defaults, a few custom flags and binary/path names run through `s/k3s/rke2/`. 

Couldn't most of the K3s and RKE2 modules be merged? That way the RKE2 module should keep up feature parity with K3s without any code duplication or maintainers needing to manually migrate functionality (like this PR is doing).

I think the common stuff (systemd service, `manifests`/`images`/`autoDeployCharts`, other common opts) could be factored out into a single file which would then be used by the service defs (possibly through some kind of `mkRancherOptions`/`mkRancherConfig` functions? there's probably a cleaner way to do it but that's my first thought).

I'd like to try making a PR for this (and add myself into `meta.maintainers` of the finished module(s)), if it's at all desired and the K3s team was also okay with it.
