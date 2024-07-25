From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages: Add OpenStack Octavia client and Neutron bindings
Date: Thu, 25 Jul 2024 08:21:07 +0000
Message-ID: <322593.rc1691042746@nixpkgs.nixlore.dev>
In-Reply-To: <322593.patch.735db61d4b48@nixpkgs.nixlore.dev>
References: <322593@nixpkgs.nixlore.dev> <322593.patch.735db61d4b48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322593#discussion_r1691042746
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/os-client-config/default.nix b/pkgs/development/python-modules/os-client-config/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    stestr
> +    testscenarios
> +    testtools
> +  ];
> +
> +  checkPhase = ''
> +    stestr run
> +  '';

```suggestion
  checkPhase = ''
    runHook preCheck

    stestr run

    runHook postCheck
  '';
```
