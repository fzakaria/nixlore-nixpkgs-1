From: "man0lis" <man0lis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-session: init at 0-unstable-2024-01-17
Date: Tue, 05 Dec 2023 00:14:45 +0000
Message-ID: <266339.rc1414685881@nixpkgs.nixlore.dev>
In-Reply-To: <266339.patch.7d758e356c08@nixpkgs.nixlore.dev>
References: <266339@nixpkgs.nixlore.dev> <266339.patch.7d758e356c08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266339#discussion_r1414685881
X-GitHub-Login: man0lis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-session/package.nix b/pkgs/by-name/co/cosmic-session/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +       "launch-pad-0.1.0" = "sha256-tnbSJ/GP9GTnLnikJmvb9XrJSgnUnWjadABHF43L1zc=";
> +    };
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace Justfile --replace '#!/usr/bin/env' "#!$(command -v env)"
> +    substituteInPlace Justfile --replace 'target/release/cosmic-session' "target/${rust.lib.toRustTargetSpecShort stdenv.hostPlatform}/release/cosmic-session"
> +    substituteInPlace data/start-cosmic --replace '#!/bin/bash' "${bash}/bin/bash"

I think the hash bang got lost in the replacement.
Last argument to `substituteInPlace` should be `"#!${bash}/bin/bash"`
