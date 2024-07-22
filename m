From: "fredr" <fredr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] encore: init at version 1.39.0
Date: Mon, 22 Jul 2024 08:00:32 +0000
Message-ID: <328519.rc1686133887@nixpkgs.nixlore.dev>
In-Reply-To: <328519.rc1685107400@nixpkgs.nixlore.dev>
References: <328519@nixpkgs.nixlore.dev> <328519.rc1685107400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328519#discussion_r1686133887
X-GitHub-Login: fredr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/encore/package.nix b/pkgs/by-name/en/encore/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-71vzo52vV4VilBnLZxIWDKIY08rfTavMZ57qgi4pip8=";
> +  };
> +
> +  doCheck = true;
> +
> +  subPackages =
> +    [ "cli/cmd/encore" "cli/cmd/git-remote-encore" "cli/cmd/tsbundler-encore" ];

It is actually correct to use the root Cargo.lock file as this is a cargo workspace, so each sub project share the same lock file, see https://doc.rust-lang.org/book/ch14-03-cargo-workspaces.html

The tsparser/Cargo.lock is just a leftover from before we migrated to the workspace setup. We will remove that file
