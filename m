From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] i2p: cleanup and build jbigi from source
Date: Mon, 08 Apr 2024 14:29:10 +0000
Message-ID: <266109.rc1555940573@nixpkgs.nixlore.dev>
In-Reply-To: <266109.rc1555928267@nixpkgs.nixlore.dev>
References: <266109@nixpkgs.nixlore.dev> <266109.rc1555928267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266109#discussion_r1555940573
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/i2p/default.nix b/pkgs/tools/networking/i2p/default.nix
> @@ -1,60 +1,98 @@
> [...]
> +      "https://download.i2p2.de/releases/"
> +      "https://files.i2p-projekt.de/"
> +      "https://download.i2p2.no/releases/"
>      ];
> -    sha256 = "sha256-MO+K/K0P/6/ZTTCsMH+GtaazGOLB9EoCMAWEGh/NB3w=";
> +    hash = "sha256-JfPjjNVtXg5LCpg+k2973WxFmsChOyUMPGb8v4J8fRw=";
> +    # Remove unused binaries
> +    postFetch = "rm -r $out/installer/lib";

I want to make the src tarball smaller. Since it's not preferred I removed this.
