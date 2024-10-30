From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg: add avs2/3 options
Date: Wed, 30 Oct 2024 17:31:45 +0000
Message-ID: <337010.rc1823099879@nixpkgs.nixlore.dev>
In-Reply-To: <337010.rc1822660825@nixpkgs.nixlore.dev>
References: <337010@nixpkgs.nixlore.dev> <337010.rc1822660825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337010#discussion_r1823099879
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/davs2/package.nix b/pkgs/by-name/da/davs2/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    "out"
> +    "lib"
> +    "dev"
> +  ];
> +
> +  nativeBuildInputs = [
> +    nasm
> +    pkgsBuildBuild.binutils-unwrapped

But if we’re doing cross then `pkgsBuildBuild.binutils-wrapped` will not have the right prefix and it will fail, right?

I do not see why we need to bring in the more complicated package sets here rather than just doing what the build system expects.
