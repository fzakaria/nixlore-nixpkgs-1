From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcumgr-client: init at 0.0.4
Date: Sun, 07 Apr 2024 19:38:49 +0000
Message-ID: <301926.rc1555048837@nixpkgs.nixlore.dev>
In-Reply-To: <301926.rc1554624438@nixpkgs.nixlore.dev>
References: <301926@nixpkgs.nixlore.dev> <301926.rc1554624438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301926#discussion_r1555048837
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcumgr-client/package.nix b/pkgs/by-name/mc/mcumgr-client/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  postPatch = ''
> +    ln -s ${./Cargo.lock} Cargo.lock
> +  '';
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ udev ] ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.IOKit ];

I made it Linux-specific.
