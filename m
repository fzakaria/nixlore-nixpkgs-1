From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spl: init at 0.3.2
Date: Sat, 07 Sep 2024 15:31:48 +0000
Message-ID: <340203.rc1748423397@nixpkgs.nixlore.dev>
In-Reply-To: <340203.rc1747850792@nixpkgs.nixlore.dev>
References: <340203@nixpkgs.nixlore.dev> <340203.rc1747850792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340203#discussion_r1748423397
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spl/package.nix b/pkgs/by-name/sp/spl/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "0.3.1";
> +  src = pkgs.fetchgit {
> +    url = "https://git.tudbut.de/tudbut/spl";
> +    rev = "v${version}";
> +    hash = "sha256-Bj3voUwyqUWg1f86l/Vob+kb5jJUZmf0ZG9IxyYjgh0=";
> +  };
> +in
> +pkgs.rustPlatform.buildRustPackage {

I'm unaware of how significant the performance impact is but there are significantly more Rust packages using `rec` than `let ... in`.

Generally I think following the Rust documentation helps make the code base more consistent for everyone, and a treewide change would be ideal if there was a consensus on changing this (as well as a documentation update).
