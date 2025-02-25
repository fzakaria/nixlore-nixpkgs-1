From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macos-defaults: init at 0.2.0
Date: Tue, 25 Feb 2025 21:57:37 +0000
Message-ID: <385079.rc1970600836@nixpkgs.nixlore.dev>
In-Reply-To: <385079.patch.8310c41e61a0@nixpkgs.nixlore.dev>
References: <385079@nixpkgs.nixlore.dev> <385079.patch.8310c41e61a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385079#discussion_r1970600836
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macos-defaults/package.nix b/pkgs/by-name/ma/macos-defaults/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    "--skip=defaults::tests::plist_path_tests"
> +    # accesses system_profiler
> +    "--skip=defaults::tests::test_get_hardware_uuid"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {

Removed `with`! I saw it being used in other packages and mostly copied it over. But much prefer the approach without it if that's the new preferred style.
