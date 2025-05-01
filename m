From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsupermesh: init at 2025.3.0
Date: Thu, 01 May 2025 17:50:48 +0000
Message-ID: <403098.rc2070580651@nixpkgs.nixlore.dev>
In-Reply-To: <403098.patch.7a5080241174@nixpkgs.nixlore.dev>
References: <403098@nixpkgs.nixlore.dev> <403098.patch.7a5080241174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403098#discussion_r2070580651
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsupermesh/package.nix b/pkgs/by-name/li/libsupermesh/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  nativeCheckInputs = [ mpiCheckPhaseHook ];
> +
> +  # On aarch64-darwin platform, the test program segfault at the line
> +  # https://github.com/firedrakeproject/libsupermesh/blob/09af7c9a3beefc715fbdc23e46fdc96da8169ff6/src/tests/test_parallel_p1_inner_product_2d.F90#L164
> +  # in defining the lambda subroutine pack_data_b with variable field_b.
> +  # This error is test source and compiler related and does not indicate broken functionality of libsupermesh.
> +  doCheck = !(stdenv.hostPlatform.system == "aarch64-darwin");

Looks good to me.

Once #379426 is merged, it would be a good idea to just skip the test rather than disabling tests entirely on Darwin, but that can be done in a later PR.
