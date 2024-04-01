From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-information: init at 0.4.2
Date: Mon, 01 Apr 2024 18:07:09 +0000
Message-ID: <300703.rc1546660512@nixpkgs.nixlore.dev>
In-Reply-To: <300703.patch.fba585953a0b@nixpkgs.nixlore.dev>
References: <300703@nixpkgs.nixlore.dev> <300703.patch.fba585953a0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300703#discussion_r1546660512
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-information/package.nix b/pkgs/by-name/ca/cargo-information/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    lockFile = ./Cargo.lock;
> +    outputHashes = {
> +      "cargo-test-macro-0.1.0" = "sha256-4u3Ium+WYBdyocuehDulRgUOR74JC6AUI2+A5xlnUGw=";
> +    };
> +  };
> +
> +  # The tests require network access which is not available in sandboxed Nix builds.
> +  doCheck = false;

Looks like not all tests require network. Maybe a
```nix
  checkFlags = [
    # reason for disabling test
    "--skip=example::tests:example_test"
  ];
```
is better.
