From: "erri120" <erri120@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Fri, 31 May 2024 11:22:18 +0000
Message-ID: <270372.rc1622280199@nixpkgs.nixlore.dev>
In-Reply-To: <270372.rc1622200097@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev> <270372.rc1622200097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#discussion_r1622280199
X-GitHub-Login: erri120
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexus-mods-app/package.nix b/pkgs/by-name/ne/nexus-mods-app/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +              ++ lib.optionals (! enableUnfree) [
> +                "FullyQualifiedName!=NexusMods.Games.FOMOD.Tests.FomodXmlInstallerTests.InstallsFilesSimple_UsingRar"
> +              ]
> +            )
> +        )
> +      ]
> +    )
> +  ];

We run tests as part of our CI pipeline when PRs are submitted and merged, so published released have passing tests. Running these tests again here is very redundant. There are only a handful of tests that might be useful to run on. We run our tests on the `ubuntu-latest` GitHub Runner, and unless we're testing something super specific on Linux that might be different between that runner and NixOS, it's not really worth it to run these tests again.
