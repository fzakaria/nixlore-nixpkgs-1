From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] curl: add hyper support
Date: Wed, 20 Nov 2024 13:01:36 +0000
Message-ID: <357552.rc1850278864@nixpkgs.nixlore.dev>
In-Reply-To: <357552.patch.97a7d87cdeea@nixpkgs.nixlore.dev>
References: <357552@nixpkgs.nixlore.dev> <357552.patch.97a7d87cdeea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357552#discussion_r1850278864
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libhyper/package.nix b/pkgs/by-name/li/libhyper/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    hash = "sha256-neFCZfMWm+FV+VlSXpvrxaGj+wF+exVDZv3JG4wiX7o=";
> +  };
> +
> +  # Add a Cargo.lock
> +  #
> +  # Make sure rustc always emits cdylib artifacts
> +  postPatch = ''
> +    ln -sf ${./Cargo.lock} Cargo.lock

Upstream does not commit their lockfiles?

I think a better approach would be to ask upstream to commit their lockfile, mentioning our reproducibility requirements which needs the lockfile to compare the hash with.
