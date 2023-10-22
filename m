From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/incus: init module and tests
Date: Sun, 22 Oct 2023 20:53:54 +0000
Message-ID: <262347.rc1367968049@nixpkgs.nixlore.dev>
In-Reply-To: <262347.patch.f12af77bd8af@nixpkgs.nixlore.dev>
References: <262347@nixpkgs.nixlore.dev> <262347.patch.f12af77bd8af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262347#discussion_r1367968049
X-GitHub-Login: h7x4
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

These comments doesn't make sense to me, because you actively override this number during testing. I think these comments should either be removed, or if the lines are required for other reasons, the comments should be updated to not cause anyone to think the lines could be removed.
