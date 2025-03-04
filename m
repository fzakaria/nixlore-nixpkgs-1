From: "pseudocc" <pseudocc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] intel-npu-driver: init at 1.26.0
Date: Tue, 04 Mar 2025 09:08:17 +0000
Message-ID: <382756.rc1978958450@nixpkgs.nixlore.dev>
In-Reply-To: <382756.rc1978324095@nixpkgs.nixlore.dev>
References: <382756@nixpkgs.nixlore.dev> <382756.rc1978324095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382756#discussion_r1978958450
X-GitHub-Login: pseudocc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-npu-driver/package.nix b/pkgs/by-name/in/intel-npu-driver/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +      cmake
> +      git
> +    ];
> +  };
> +
> +  mkInstallPhase = lib.concatMapStringsSep "\n" (
> +    component: "cmake --install . --component ${component} --prefix $out"
> +  );

I failed to find the make targets to do identical stuffs than this, I guess we just use this `--component` option here.
