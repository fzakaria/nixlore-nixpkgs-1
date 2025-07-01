From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: 0-unstable-2025-06-24 -> 0-unstable-2025-07-10, fix update script
Date: Tue, 01 Jul 2025 13:35:19 +0000
Message-ID: <421460.rc2177627066@nixpkgs.nixlore.dev>
In-Reply-To: <421460.patch.5c66f57cf16d@nixpkgs.nixlore.dev>
References: <421460@nixpkgs.nixlore.dev> <421460.patch.5c66f57cf16d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421460#discussion_r2177627066
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
> @@ -29,20 +28,24 @@
> [...]
>    };
>  
> +  # The original postPatch for shell-integration is moved here to be always applied
> +  # and not depend on the version string.
>    postPatch =
> +    lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      # many tests fail with: No such file or directory
> +      rm -r wezterm-ssh/tests

Aren't these lines already in the code a couple lines further down? Now they are there twice.
