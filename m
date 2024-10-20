From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wgpu-native: init at 22.1.0.5
Date: Sun, 20 Oct 2024 10:01:19 +0000
Message-ID: <348084.rc1807750870@nixpkgs.nixlore.dev>
In-Reply-To: <348084.patch.1a01da569c6f@nixpkgs.nixlore.dev>
References: <348084@nixpkgs.nixlore.dev> <348084.patch.1a01da569c6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348084#discussion_r1807750870
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wg/wgpu-native/package.nix b/pkgs/by-name/wg/wgpu-native/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +        CoreServices
> +        QuartzCore
> +        AppKit
> +      ]
> +    );
> +
> +  LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
> +  doCheck = false;

Why?

1. If there are only parts of tests failing, try disabling them. https://nixos.org/manual/nixpkgs/unstable/#disabling-package-tests
2. If that's not a case, add an annotation here to indicate why you disabled tests.
