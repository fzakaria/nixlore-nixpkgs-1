From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tribler: 7.14.0 -> 8.2.3
Date: Sun, 09 Mar 2025 12:30:58 +0000
Message-ID: <388333.rc1986310994@nixpkgs.nixlore.dev>
In-Reply-To: <388333.patch.df3bc5326076@nixpkgs.nixlore.dev>
References: <388333@nixpkgs.nixlore.dev> <388333.patch.df3bc5326076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388333#discussion_r1986310994
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tribler/package.nix b/pkgs/by-name/tr/tribler/package.nix
> @@ -1,131 +1,144 @@
> [...]
> +  src = fetchFromGitHub {
> +    rev = "v${version}";
> +    owner = "tribler";
> +    repo = "tribler";
> +    hash = "sha256-hQ9O/ZqE7ZTduaFfdvS3szaJGwrv0Ch/HlcwMW23PPM=";
> +  };
> +
> +  ipv8-rust-tunnels = python3.pkgs.buildPythonPackage rec {

You can optionally put this into a seperate .nix file and then use callPackage to load it

So this file is shorter
