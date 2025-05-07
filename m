From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] getdns: add option to compile for stub mode only
Date: Wed, 07 May 2025 16:28:14 +0000
Message-ID: <366065.rc2078033502@nixpkgs.nixlore.dev>
In-Reply-To: <366065.patch.97cf9abe071c@nixpkgs.nixlore.dev>
References: <366065@nixpkgs.nixlore.dev> <366065.patch.97cf9abe071c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366065#discussion_r2078033502
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stubby/package.nix b/pkgs/by-name/st/stubby/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  buildInputs =
> +    [
> +      getdns
> +      libyaml
> +      openssl
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [ systemd ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.Security ];

This line is the culprit.
