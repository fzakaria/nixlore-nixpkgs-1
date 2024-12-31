From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] balatro: init at 1.0.1n, lovely-injector: init at 0.6.0
Date: Tue, 31 Dec 2024 16:38:23 +0000
Message-ID: <338610.rc1900190995@nixpkgs.nixlore.dev>
In-Reply-To: <338610.rc1900190458@nixpkgs.nixlore.dev>
References: <338610@nixpkgs.nixlore.dev> <338610.rc1900190458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338610#discussion_r1900190995
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lovely-injector/package.nix b/pkgs/by-name/lo/lovely-injector/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "lovely-injector";
> +  inherit version;
> +  src = lovelyInjector;
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-Mkmj+ENdUge1V1cVAQOV2K01sYKEyhxTse0f5o6H6Xc=";
> +  # Disable tests, they are broken on my machine
> +  doCheck = false;

Seems the tests still fail
```
Failed to parse argument.: DoesNotRequireValue(Long("test-threads"))
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
