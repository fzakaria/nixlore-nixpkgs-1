From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kaminpar: init at 3.5.1
Date: Mon, 26 May 2025 16:20:09 +0000
Message-ID: <394871.rc2107623504@nixpkgs.nixlore.dev>
In-Reply-To: <394871.rc2104331406@nixpkgs.nixlore.dev>
References: <394871@nixpkgs.nixlore.dev> <394871.rc2104331406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394871#discussion_r2107623504
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kaminpar/package.nix b/pkgs/by-name/ka/kaminpar/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    (lib.cmakeBool "KAMINPAR_BUILD_WITH_MTUNE_NATIVE" false)
> +    (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
> +    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_KASSERT" "${kassert-src}")
> +    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_KAGEN" "${kagen-src}")
> +    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_GOOGLETEST" "${google-test-src}")
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };

can we use system gtest here, googletest is actually gtest in nixpkgs
