From: "shard77" <shard77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalpel: init at 2.1
Date: Thu, 04 Jan 2024 20:41:19 +0000
Message-ID: <278750.rc1442234276@nixpkgs.nixlore.dev>
In-Reply-To: <278750.rc1442214035@nixpkgs.nixlore.dev>
References: <278750@nixpkgs.nixlore.dev> <278750.rc1442214035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278750#discussion_r1442234276
X-GitHub-Login: shard77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scalpel/package.nix b/pkgs/by-name/sc/scalpel/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  postPatch = ''
> +    sed -i \
> +      -e 's|#define\s*SCALPEL_DEFAULT_CONFIG_FILE\s.*"scalpel.conf"|#define SCALPEL_DEFAULT_CONFIG_FILE "${placeholder "out"}/share/scalpel/scalpel.conf"|' \
> +      src/scalpel.h
> +  '';
> +
> +  CXXFLAGS = "-std=c++14";

Without it, it was using C++17, the project being based on C++14, I had runtime errors thrown on build.
