From: "TakodaS" <TakodaS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/headscale: test dns records config
Date: Wed, 26 Feb 2025 18:31:11 +0000
Message-ID: <384749.rc1972135329@nixpkgs.nixlore.dev>
In-Reply-To: <384749.patch.ce6c940c90a2@nixpkgs.nixlore.dev>
References: <384749@nixpkgs.nixlore.dev> <384749.patch.ce6c940c90a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384749#discussion_r1972135329
X-GitHub-Login: TakodaS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/headscale.nix b/nixos/tests/headscale.nix
> @@ -88,6 +97,7 @@ import ./make-test-python.nix (
>        # Check that they are reachable from the tailnet
>        peer1.wait_until_succeeds("tailscale ping peer2")
>        peer2.wait_until_succeeds("tailscale ping peer1.tailnet")
> +      assert "100.64.0.2" in peer1.wait_until_succeeds("${lib.getExe pkgs.dig} +short foo.bar")

`assert ... ==` didn't want to work for some reason :(
