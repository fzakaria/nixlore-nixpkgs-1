From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests: init cosmic modules
Date: Mon, 07 Apr 2025 14:20:42 +0000
Message-ID: <396506.rc2031357391@nixpkgs.nixlore.dev>
In-Reply-To: <396506.rc2030216828@nixpkgs.nixlore.dev>
References: <396506@nixpkgs.nixlore.dev> <396506.rc2030216828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396506#discussion_r2031357391
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -338,6 +338,30 @@ in
> [...]
> +    _module.args.enableXWayland = false;
> +  };
> +  cosmic-autologin-noxwayland = runTest {
> +    imports = [ ./cosmic.nix ];
> +    _module.args.testName = "cosmic-autologin-noxwayland";
> +    _module.args.enableAutologin = true;
> +    _module.args.enableXWayland = false;
> +  };

Yes and no. We are testing it by checking if it launches or not. It may crash for some reason. That is something we want to monitor for. In that case, is a `passthru.tests` still necessary?
