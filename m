From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libkrun-efi: init at 1.15.1, krunkit: init at 1.0.0 (Supersedes #416870)
Date: Wed, 13 Aug 2025 02:44:40 +0000
Message-ID: <417062.rc2271937788@nixpkgs.nixlore.dev>
In-Reply-To: <417062.patch.a8464be051fe@nixpkgs.nixlore.dev>
References: <417062@nixpkgs.nixlore.dev> <417062.patch.a8464be051fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417062#discussion_r2271937788
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libkrun-efi/package.nix b/pkgs/by-name/li/libkrun-efi/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +  pkg-config,
> +  rustc,
> +  rustPlatform,
> +  rutabaga_gfx,
> +  stdenv,
> +  virglrenderer,
> +  vulkan-headers,
> +  withGpu ? false,

consider adding `passthru.tests.withGpu = libkrun-efi.override { withGpu = true; }` to define a test case for the alternative configuration.
