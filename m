From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wivrn: init at 0.10.1
Date: Mon, 01 Jan 2024 20:25:09 +0000
Message-ID: <278126.rc1439080736@nixpkgs.nixlore.dev>
In-Reply-To: <278126.patch.19e0a58bcc6f@nixpkgs.nixlore.dev>
References: <278126@nixpkgs.nixlore.dev> <278126.patch.19e0a58bcc6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278126#discussion_r1439080736
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +    pkg-config
> +    cmake
> +    python3
> +  ];
> +
> +  cmakeFlags = [
> +    "-DUSE_SYSTEM_FREETYPE=1"
> +    "-DFETCHCONTENT_TRY_FIND_PACKAGE_MODE=ALWAYS"

Since it's a new package, maybe consider adopting `lib.cmakeBool` and `lib.cmakeFeature` right away
