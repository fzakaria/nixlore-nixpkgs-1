From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chirp: 0.4.0-unstable-2024-05-24 -> 0.4.0-unstable-2024-07-05, python311Packages.suds: init at 1.1.2
Date: Thu, 11 Jul 2024 12:14:07 +0000
Message-ID: <326171.rc1673909890@nixpkgs.nixlore.dev>
In-Reply-To: <326171.rc1673772534@nixpkgs.nixlore.dev>
References: <326171@nixpkgs.nixlore.dev> <326171.rc1673772534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326171#discussion_r1673909890
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/suds/default.nix b/pkgs/development/python-modules/suds/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-HVz6dBFxk7JEpCM/JGxIPZ9BGYtEjF8UqLrRHE9knys=";
> +  };
> +
> +  propagatedBuildInputs = with python311Packages; [
> +    six
> +  ];

and `six` should go to `nativeBuildInputs` because it isn't needed in runtime.
