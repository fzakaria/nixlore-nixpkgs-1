From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-i2c: init at 0-unstable-2024-12-16
Date: Fri, 28 Feb 2025 21:55:45 +0000
Message-ID: <371679.rc1976050723@nixpkgs.nixlore.dev>
In-Reply-To: <371679.patch.98d4d387a725@nixpkgs.nixlore.dev>
References: <371679@nixpkgs.nixlore.dev> <371679.patch.98d4d387a725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371679#discussion_r1976050723
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/amdgpu-i2c/default.nix b/pkgs/os-specific/linux/amdgpu-i2c/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    sha256 = "sha256-GVyrwnwNSBW4OCNDqQMU6e31C4bG14arC0MPkRWfiJQ=";
> +  };
> +
> +  hardeningDisable = [ "pic" ];
> +
> +  nativeBuildInputs = kernel.moduleBuildDependencies;
> +
> +  KDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";

Is KDIR needed for more than the two string interpolations below? I.e. it is really needed as a bash / environment variable, too?

If not - let's move it to a `let` block.
