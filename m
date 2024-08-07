From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tlclient: init at 4.16.0
Date: Wed, 07 Aug 2024 17:31:42 +0000
Message-ID: <293173.rc1707522203@nixpkgs.nixlore.dev>
In-Reply-To: <293173.patch.45b62c22ea46@nixpkgs.nixlore.dev>
References: <293173@nixpkgs.nixlore.dev> <293173.patch.45b62c22ea46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293173#discussion_r1707522203
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/tlclient/default.nix b/pkgs/applications/networking/remote/tlclient/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  src = fetchurl {
> +    # x86_64 arch tarball
> +    url = "https://www.cendio.com/downloads/clients/tl-${version}-client-linux-dynamic-x86_64.tar.gz";
> +    sha256 = "ea3a92186cbaf71cc4ab692b3baeadd94b3836242e58705a38fe3683f4f18691";
> +  };
> +
> +  nativeBuildInputs = [ autoPatchelfHook copyDesktopItems ];
> +  propagatedBuildInputs = [ alsa-lib libX11 pcsclite ];

why are these propagated?
