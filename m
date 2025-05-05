From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sobjectizer: init at 5.8.4
Date: Mon, 05 May 2025 13:22:53 +0000
Message-ID: <403862.rc2073441029@nixpkgs.nixlore.dev>
In-Reply-To: <403862.rc2072373627@nixpkgs.nixlore.dev>
References: <403862@nixpkgs.nixlore.dev> <403862.rc2072373627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403862#discussion_r2073441029
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sobjectizer/package.nix b/pkgs/by-name/so/sobjectizer/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  cmakeDir = "../dev";
> +
> +  cmakeFlags = lib.optionals (buildExamples) [ "-DBUILD_EXAMPLES=ON" ] ++
> +               lib.optionals (buildTests)    [ "-DBUILD_TESTS=ON" ] ++

`finalAttrs.doCheck` references the `doCheck` value set in the file, which helps you not have to repeat yourself.
It also respects `override` directives that are external to the file, so that one can disable the tests without having to change the file's contents.
