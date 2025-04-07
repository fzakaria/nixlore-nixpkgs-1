From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests: init cosmic modules
Date: Mon, 07 Apr 2025 03:59:48 +0000
Message-ID: <396506.rc2030420125@nixpkgs.nixlore.dev>
In-Reply-To: <396506.rc2030216828@nixpkgs.nixlore.dev>
References: <396506@nixpkgs.nixlore.dev> <396506.rc2030216828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396506#discussion_r2030420125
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

https://nixos.org/manual/nixpkgs/stable/#var-passthru-tests-nixos

Let's say, cosmic-comp is used in nixosTest.cosmic, so you'd add:

```nix
{ nixosTests, ... }:
{
  # ...
  passthru.tests = {
    inherit (nixosTests) cosmic;
  };
}
```

to the .nix file of cosmic. 

After this running `cosmic-comp.passthru.tests` would run all the tests defined there. Usually Ofborg auto runs these tests after building the package.
