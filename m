From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Package.ssort: init at 0.13.0
Date: Thu, 11 Jul 2024 00:26:42 +0000
Message-ID: <324722.rc1673238384@nixpkgs.nixlore.dev>
In-Reply-To: <324722.rc1672626656@nixpkgs.nixlore.dev>
References: <324722@nixpkgs.nixlore.dev> <324722.rc1672626656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324722#discussion_r1673238384
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ssort/default.nix b/pkgs/development/python-modules/ssort/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    pyyaml
> +  ];
> +
> +  preCheck = ''
> +    substituteInPlace tests/test_executable.py \
> +      --replace-fail '["ssort"]' "['${placeholder "out"}/bin/ssort']" \
> +      --replace-fail '["ssort",' "['${placeholder "out"}/bin/ssort',"
> +  '';

Sorry for the lack of explanation.
If patched, the patch needs to be updated every time the source is updated.
Adding environment variables is a more common solution and a more stable way.
