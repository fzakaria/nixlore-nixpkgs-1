From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lanzaboote-tool: init at 0.3.0
Date: Fri, 27 Oct 2023 13:50:34 +0000
Message-ID: <263712.rc1374616156@nixpkgs.nixlore.dev>
In-Reply-To: <263712@nixpkgs.nixlore.dev>
References: <263712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263712#discussion_r1374616156
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/lanzaboote/tool.nix b/pkgs/tools/system/lanzaboote/tool.nix
> @@ -0,0 +1,50 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-Fb5TeRTdvUlo/5Yi2d+FC8a6KoRLk2h1VE0/peMhWPs=";
> +  };
> +
> +  sourceRoot = "source/rust/tool";
> +  cargoHash = "sha256-ebaLnq2takCEvbHVqkI73FVTwjn1u80nnuy+GzVnROA=";
> +
> +  env.TEST_SYSTEMD = systemd;

Ideally, we could make this dependency conditional on `doCheck`, but we don't have `finalAttrs` support for `buildRustPackage` yet #194475. We could have an additional `doCheck` argument but I have no strong opinion.
