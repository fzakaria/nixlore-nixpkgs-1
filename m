From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mitmproxy: 11.0.2 -> 11.1.3; python3Packages.mitmproxy-rs: 0.10.7 -> 0.11.5; python3Packages.mitmproxy-linux: init at 0.11.5
Date: Wed, 19 Feb 2025 17:10:37 +0000
Message-ID: <373425.rc1962070453@nixpkgs.nixlore.dev>
In-Reply-To: <373425.patch.413ba94fdfa4@nixpkgs.nixlore.dev>
References: <373425@nixpkgs.nixlore.dev> <373425.patch.413ba94fdfa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373425#discussion_r1962070453
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mitmproxy-rs/default.nix b/pkgs/development/python-modules/mitmproxy-rs/default.nix
> @@ -3,46 +3,43 @@
> [...]
> -  ];
> +  dependencies =
> +    lib.optionals stdenv.hostPlatform.isLinux [ mitmproxy-linux ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [ mitmproxy-macos ];
> +  # not packaged yet
> +  # ++ lib.optionals stdenv.hostPlatform.isWindows [ mitmproxy-windows ]
> +
> +  doCheck = false;

Same here
