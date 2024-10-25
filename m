From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tideways-cli: init at 1.2.2
Date: Fri, 25 Oct 2024 19:52:45 +0000
Message-ID: <351192.rc1817267083@nixpkgs.nixlore.dev>
In-Reply-To: <351192.patch.880de9943e94@nixpkgs.nixlore.dev>
References: <351192@nixpkgs.nixlore.dev> <351192.patch.880de9943e94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351192#discussion_r1817267083
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tideways-cli/package.nix b/pkgs/by-name/ti/tideways-cli/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +        hash = "sha256-RfCTl61r/zfWy/3W+zmrSaAjIWe52POfZnzsmm5loD4=";
> +      };
> +      "aarch64-darwin" = fetchurl {
> +        url = "https://s3-eu-west-1.amazonaws.com/tideways/cli/${finalAttrs.version}/tideways-cli_macos_arm64-${finalAttrs.version}.tar.gz";
> +        hash = "sha256-4N4hUvbf8b9BnKUY4YTsB76Z35DmSTyWv6BC+bqJNCI=";
> +      };
> +    };
> +    updateScript = writeShellScript "update-tideways-cli" ''

How about using `writeShellApplication` and avoid building up the `PATH` manually by passing the dependencies in `runtimeInputs` attr ?
