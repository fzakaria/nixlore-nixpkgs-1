From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-alloy: 1.5.1 -> 1.6.1
Date: Sun, 02 Feb 2025 21:38:03 +0000
Message-ID: <378611.rc1938585500@nixpkgs.nixlore.dev>
In-Reply-To: <378611.rc1938577800@nixpkgs.nixlore.dev>
References: <378611@nixpkgs.nixlore.dev> <378611.rc1938577800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378611#discussion_r1938585500
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grafana-alloy/package.nix b/pkgs/by-name/gr/grafana-alloy/package.nix
> @@ -17,17 +17,23 @@
> [...]
> +    hash = "sha256-7NcSe+6MqS5Bxu64qaJKKxSsQYYEqeGGRgDpcag8t1I=";
>    };
>  
>    proxyVendor = true;
> -  vendorHash = "sha256-YreRPoAxPuuulsqtWix1ZumpKUJb32iTNe0ZiIBYhY0=";
> +  vendorHash = "sha256-DmSyEgEIJEMOOfOQxDZUGT81Iw6QO0gOhSkXSilL16g=";
> +
> +  # At the time of writing, go 1.23.5 is still in staging-next and as such is not yet

As per https://go.dev/doc/devel/release#go1.23.0, go 1.23.5 is mostly a security release: https://github.com/golang/go/issues?q=milestone%3AGo1.23.5+label%3ACherryPickApproved

And Grafana Labs maintains their own Go Docker images and pins the version to whatever is in there.

For reference, `pkgs.grafana` gained a similar `postPatch` in #378017: 43ff2cea63af829c5cb0da73dc973ef843c02dcd

So I don't think we risk breaking something due to this, even considering <https://github.com/grafana/agent/issues/6972>.

But up to you. I can wait :)
