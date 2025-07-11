From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidyPackages: modernize and clean up
Date: Fri, 11 Jul 2025 22:07:15 +0000
Message-ID: <424443.rc2201962062@nixpkgs.nixlore.dev>
In-Reply-To: <424443.patch.0c1a3a55ca00@nixpkgs.nixlore.dev>
References: <424443@nixpkgs.nixlore.dev> <424443.patch.0c1a3a55ca00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424443#discussion_r2201962062
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/mopidy.nix b/pkgs/applications/audio/mopidy/mopidy.nix
> @@ -50,25 +50,26 @@ pythonPackages.buildPythonApplication rec {
> [...]
> +      gst-python
> +      pygobject3
> +      pykka
> +      requests
> +      setuptools
> +      tornado
> +    ]
> +    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ dbus-python ];

I swapped `lib.optional` for `lib.optionals`.
I can revert this, but I find it more readable as `lib.optionals`
