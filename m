From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: use nix coredns package by default
Date: Mon, 14 Jul 2025 08:19:41 +0000
Message-ID: <424296.c3068345889@nixpkgs.nixlore.dev>
In-Reply-To: <424296@nixpkgs.nixlore.dev>
References: <424296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424296#issuecomment-3068345889
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@djds I didn't really look at the upstream image tbh. I only checked that the Kubernetes dns-tests still pass with the NixOS image. But the upstream Dockerfile is here: https://github.com/coredns/coredns/blob/master/Dockerfile

I can see that it has ca-certificates and libcap. I don't know for what usecase Coredns would need that? But CoreDNS is kind of a swiss army knife. We can add pkgs.libcap and pkgs.cacert? What do you think? :) IMHO... As the _default_ for nixos/kubernetes, this is fine. Users can always override the with a custom image if they need more features.
