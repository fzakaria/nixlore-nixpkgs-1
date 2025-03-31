From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wgpu-py: init at 0.21.1
Date: Mon, 31 Mar 2025 12:53:26 +0000
Message-ID: <383803.rc2020990481@nixpkgs.nixlore.dev>
In-Reply-To: <383803.rc2020429953@nixpkgs.nixlore.dev>
References: <383803@nixpkgs.nixlore.dev> <383803.rc2020429953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383803#discussion_r2020990481
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wgpu-py/default.nix b/pkgs/development/python-modules/wgpu-py/default.nix
> @@ -0,0 +1,157 @@
> [...]
> +
> +  # wgpu-py expects to have an appropriately named wgpu-native library in wgpu/resources
> +  preBuild = ''
> +    cp ${wgpu-native}/lib/libwgpu_native${stdenv.hostPlatform.extensions.library} \
> +      wgpu/resources/libwgpu_native-release${stdenv.hostPlatform.extensions.library}
> +  '';
> +
> +  build-system = [ hatchling ] ++ optional-dependencies.docs;

The `doc` dependencies? They're not needed at runtime, so I thought they'd be better kept in the `build-system` area. What's the correct attribute instead?
