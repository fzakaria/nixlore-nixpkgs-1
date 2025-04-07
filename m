From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests: init cosmic modules
Date: Mon, 07 Apr 2025 04:06:29 +0000
Message-ID: <396506.rc2030423725@nixpkgs.nixlore.dev>
In-Reply-To: <396506.rc2030216828@nixpkgs.nixlore.dev>
References: <396506@nixpkgs.nixlore.dev> <396506.rc2030216828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396506#discussion_r2030423725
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

Interesting. I didn't know this!

If I understand this correctly, once we add a `passthru.tests` to the `cosmic-comp` package, everytime it is updated, the tests mentioned inside it will be triggered by Ofborg in GitHub PR actions. Right?

If the above assumption is true, I think we need to add these tests to all packages consumed by the tests (and by extension, the packages used by the modules). Is that the correct assumption as well?
