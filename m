From: "JohnMolotov" <JohnMolotov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qqsp: init at 1.9, qsp: init at 0-unstable-2024-11-27
Date: Wed, 18 Dec 2024 01:36:04 +0000
Message-ID: <363124.rc1889472675@nixpkgs.nixlore.dev>
In-Reply-To: <363124.rc1889430937@nixpkgs.nixlore.dev>
References: <363124@nixpkgs.nixlore.dev> <363124.rc1889430937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363124#discussion_r1889472675
X-GitHub-Login: JohnMolotov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qs/qsp/package.nix b/pkgs/by-name/qs/qsp/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +  buildInputs = [ oniguruma ];
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ];
> +  cmakeFlags = [ (lib.cmakeBool "USE_INSTALLED_ONIGURUMA" true) ];
> +  meta = with lib; {

Oh, I saw other packages doing that, so I assumed it was standard. Fixed
