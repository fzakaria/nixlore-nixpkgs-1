From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smc-fuzzer: init at 0-unstable-2020-12-23
Date: Mon, 05 Aug 2024 22:59:45 +0000
Message-ID: <332586.rc1704704585@nixpkgs.nixlore.dev>
In-Reply-To: <332586.patch.7dce60342b47@nixpkgs.nixlore.dev>
References: <332586@nixpkgs.nixlore.dev> <332586.patch.7dce60342b47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332586#discussion_r1704704585
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smc-fuzzer/package.nix b/pkgs/by-name/sm/smc-fuzzer/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rev = "ed60c4efeddea8a9778a976c49c650eee3840eac";
> +    hash = "sha256-FyiFSVeO46UnBrpC8AhSuGe7alo37pT8J1qQWGPqV2U=";
> +  };
> +
> +  buildInputs = [ swiftPackages.apple_sdk.frameworks.AppKit ];
> +
> +  installPhase = ''
> +    install -Dm 555 smc -t $out/bin

1. do not forget `runHook` s
2. the permission should be 755
