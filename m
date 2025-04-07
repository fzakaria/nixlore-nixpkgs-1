From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests: init cosmic modules
Date: Mon, 07 Apr 2025 13:09:30 +0000
Message-ID: <396506.rc2031209378@nixpkgs.nixlore.dev>
In-Reply-To: <396506.rc2030216828@nixpkgs.nixlore.dev>
References: <396506@nixpkgs.nixlore.dev> <396506.rc2030216828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396506#discussion_r2031209378
X-GitHub-Login: JohnRTitor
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

> everytime it is updated, the tests mentioned inside it will be triggered by Ofborg in GitHub PR actions

yes

> we need to add these tests to all packages consumed by the tests

also yes, but only cosmic packages of course.
