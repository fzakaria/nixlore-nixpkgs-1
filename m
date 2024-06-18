From: "obreitwi" <obreitwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asfa: init at 0.10.0
Date: Tue, 18 Jun 2024 13:44:05 +0000
Message-ID: <316730.rc1644495401@nixpkgs.nixlore.dev>
In-Reply-To: <316730.rc1642806314@nixpkgs.nixlore.dev>
References: <316730@nixpkgs.nixlore.dev> <316730.rc1642806314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316730#discussion_r1644495401
X-GitHub-Login: obreitwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asfa/package.nix b/pkgs/by-name/as/asfa/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  ] ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.SystemConfiguration ];
> +
> +  nativeBuildInputs = [
> +    help2man
> +    pkg-config
> +  ];
> +
> +  doCheck = false;

Yeah, been meaning to look into that. In other projects, I would like to run integration tests against ephemeral databases in pure nix derivations. Currently, those are set up by running docker images.
