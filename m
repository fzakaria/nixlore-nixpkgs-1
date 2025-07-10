From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Thu, 10 Jul 2025 12:56:00 +0000
Message-ID: <402019.rc2197661778@nixpkgs.nixlore.dev>
In-Reply-To: <402019.patch.b86b6dbe1e73@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev> <402019.patch.b86b6dbe1e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#discussion_r2197661778
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/depthai-core/generic.nix b/pkgs/by-name/de/depthai-core/generic.nix
> @@ -0,0 +1,315 @@
> [...]
> +    (lib.cmakeBool "DEPTHAI_BASALT_SUPPORT" false)
> +
> +    # NOTE: MR to fix the broken package
> +    (lib.cmakeBool "DEPTHAI_RTABMAP_SUPPORT" false)
> +
> +    (lib.cmakeBool "DEPTHAI_BUILD_PYTHON" (args.buildPython or false))
> +    (lib.cmakeBool "DEPTHAI_BUILD_EXAMPLES" (args.enableExamples or false))
> +    (lib.cmakeBool "DEPTHAI_BUILD_TESTS" (args.enableTests or false))

This should probably just always be on, and then the test should be run in `checkPhase`. If you really want to make it optional, I suggest conditioning it on `finalAttrs.doCheck`.
