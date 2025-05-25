From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prowlarr: use DynamicUser again, configure bind mount
Date: Sun, 25 May 2025 13:34:10 +0000
Message-ID: <410531.rc2106204363@nixpkgs.nixlore.dev>
In-Reply-To: <410531.patch.71d5f0f591c7@nixpkgs.nixlore.dev>
References: <410531@nixpkgs.nixlore.dev> <410531.patch.71d5f0f591c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410531#discussion_r2106204363
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1125,7 +1125,14 @@ in
> [...]
> +  prowlarr = import ./prowlarr.nix {
> +    inherit runTest;
> +    dataDir = "/var/lib/prowlarr";
> +  };
> +  prowlarr-custom-datadir = import ./prowlarr.nix {
> +    inherit runTest;
> +    dataDir = "/srv/prowlarr";
> +  };

Instead of two tests, we could have one test that uses a specialisation and does a migration between the two storage options.

```nix
specialisation.customDataDir ={
  inheritParentConfig = true;
  configuration.services.prowlarr.dataDir = "/some/thing/else"
}
```

and in the test script migrate by calling

```
${node.machine.system.build.toplevel}/specialisation/customDataDir/bin/switch-to-configuration test"
