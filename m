From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nix.tests.compareEval
Date: Tue, 16 Apr 2024 11:55:00 +0000
Message-ID: <304332.rc1567228690@nixpkgs.nixlore.dev>
In-Reply-To: <304332.rc1567213489@nixpkgs.nixlore.dev>
References: <304332@nixpkgs.nixlore.dev> <304332.rc1567213489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304332#discussion_r1567228690
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/tests/compareEval.nix b/pkgs/tools/package-management/nix/tests/compareEval.nix
> @@ -0,0 +1,131 @@
> [...]
> +    "nixos-install-tools" = "KNOWN-UNREPRODUCIBLE";
> +    # same options.json
> +    "tests.nixos-functions.nixos-test" = "KNOWN-UNREPRODUCIBLE";
> +  };
> +
> +  evalAllAttributes = nix: mask: import ../../../../test/eval/all-attributes.nix { inherit pkgs nix mask; };
> +
> +  referenceNix = nixVersions.nix_2_13.overrideAttrs (o: {

Nix 2.3 had different logic for printing floats, and it's the only currently packaged Nix that has the old behavior.
By making 2.13 the reference version, we can check all attributes without making any exceptions (`knownIssues`).
Updates of 2.3 will be tested against 2.13, and vice versa (although that is highly unlikely to happen, because both are EOL and 2.13 doesn't receive the attention that 2.3 still does).
