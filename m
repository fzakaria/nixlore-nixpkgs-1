From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghciwatch: init at 0.5.10
Date: Thu, 02 May 2024 00:21:16 +0000
Message-ID: <308276.rc1586942766@nixpkgs.nixlore.dev>
In-Reply-To: <308276.rc1586926172@nixpkgs.nixlore.dev>
References: <308276@nixpkgs.nixlore.dev> <308276.rc1586926172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308276#discussion_r1586942766
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghciwatch/package.nix b/pkgs/by-name/gh/ghciwatch/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  cargoHash = "sha256-og7S3W+DCBlFIvKLZghLT+msBLnS1o7Rea7v2VPsDYA=";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.CoreFoundation
> +    darwin.apple_sdk.frameworks.CoreServices
> +  ];
> +
> +  # integration tests are not run but the macros need this variable to be set

My opinion on this is: failures in the integration test suite are much more likely to indicate that _my_ code is broken upstream than it is to indicate that the packaging is broken.

`passthru.tests` would be fine but I also wouldn't want to be on the hook for keeping it working, y'know?

See: https://github.com/NixOS/nixpkgs/pull/308276#discussion_r1586536716
