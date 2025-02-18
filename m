From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fiddler-everywhere: init at 6.1.0
Date: Tue, 18 Feb 2025 01:35:16 +0000
Message-ID: <382983.rc1958932594@nixpkgs.nixlore.dev>
In-Reply-To: <382983@nixpkgs.nixlore.dev>
References: <382983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382983#discussion_r1958932594
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fiddler/package.nix b/pkgs/by-name/fi/fiddler/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +      hash = "sha256-fxGwOt/+3T7LDK69H/Nm1dyGiT588YhSR4D5xO36xKk=";
> +    };
> +  };
> +
> +  extraPkgs = pkgs: [ pkgs.icu ];
> +
> +  extraInstallCommands = ''
> +    mv "$out/bin/${pname}" "$out/bin/fiddler"

I've seen this in the [`lbry` package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/lb/lbry/package.nix) where this is used to rename the binary to shorten it. Can keep all `pname` variables out of it if it's cleaner to write nix that way.
