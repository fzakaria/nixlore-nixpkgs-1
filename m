From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/incus: init module and tests
Date: Sun, 22 Oct 2023 20:39:24 +0000
Message-ID: <262347.rc1367966287@nixpkgs.nixlore.dev>
In-Reply-To: <262347.patch.1fff6a903160@nixpkgs.nixlore.dev>
References: <262347@nixpkgs.nixlore.dev> <262347.patch.1fff6a903160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262347#discussion_r1367966287
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/incus/virtual-machine.nix b/nixos/tests/incus/virtual-machine.nix
> @@ -0,0 +1,57 @@
> [...]
> +let
> +  releases = import ../../release.nix {
> +    configuration = {
> +      # Building documentation makes the test unnecessarily take a longer time:
> +      documentation.enable = lib.mkForce false;
> +
> +      # Our tests require `grep` & friends:
> +      environment.systemPackages = with pkgs; [busybox];

Where does this use grep?
