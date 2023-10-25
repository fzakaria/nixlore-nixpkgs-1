From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/incus: init module and tests
Date: Wed, 25 Oct 2023 15:08:30 +0000
Message-ID: <262347.rc1371930143@nixpkgs.nixlore.dev>
In-Reply-To: <262347.rc1367968049@nixpkgs.nixlore.dev>
References: <262347@nixpkgs.nixlore.dev> <262347.rc1367968049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262347#discussion_r1371930143
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/incus/container.nix b/nixos/tests/incus/container.nix
> @@ -0,0 +1,113 @@
> [...]
> +      diskSize = 4096;
> +
> +      # Since we're testing `limits.cpu`, we've gotta have a known number of
> +      # cores to lean on
> +      cores = 2;
> +
> +      # Ditto, for `limits.memory`
> +      memorySize = 512;

These resources are for the test VM, not the guests. I've updated the comment.
