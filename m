From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Sun, 16 Nov 2025 21:30:42 +0000
Message-ID: <423867.rc2532254678@nixpkgs.nixlore.dev>
In-Reply-To: <423867.patch.23d92890e0d3@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.patch.23d92890e0d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2532254678
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dawarich/package.nix b/pkgs/by-name/da/dawarich/package.nix
> @@ -0,0 +1,165 @@
> [...]
> +      # and https://github.com/ruby/openssl/issues/949#issuecomment-3370358680
> +      ./0002-openssl-hotfix.diff
> +    ];
> +    postPatch = ''
> +      substituteInPlace ./Gemfile \
> +        --replace-fail "ruby File.read('.ruby-version').strip" "ruby '>= 3.4.0'"
> +    '';
> +  };

Why not just use `patches`? This would be harder to override so if there's a technical reason to needing this, might be good to have `unpatchedSource` be `src.src` so overrides would be easier to apply.
