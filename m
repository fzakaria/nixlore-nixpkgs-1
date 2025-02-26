From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/headscale: test dns records config
Date: Wed, 26 Feb 2025 18:18:44 +0000
Message-ID: <384749.rc1972119004@nixpkgs.nixlore.dev>
In-Reply-To: <384749.patch.ce6c940c90a2@nixpkgs.nixlore.dev>
References: <384749@nixpkgs.nixlore.dev> <384749.patch.ce6c940c90a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384749#discussion_r1972119004
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/headscale.nix b/nixos/tests/headscale.nix
> @@ -88,6 +97,7 @@ import ./make-test-python.nix (
>        # Check that they are reachable from the tailnet
>        peer1.wait_until_succeeds("tailscale ping peer2")
>        peer2.wait_until_succeeds("tailscale ping peer1.tailnet")
> +      peer1.wait_until_succeeds("tailscale ping foo.bar")

Should we use dig and check if it returns 100.64.0.2 ?
