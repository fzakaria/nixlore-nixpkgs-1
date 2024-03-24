From: "dwf" <dwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_6.hiprand: init at 6.0.2
Date: Sun, 24 Mar 2024 23:17:57 +0000
Message-ID: <298451.rc1536934211@nixpkgs.nixlore.dev>
In-Reply-To: <298451.rc1536712718@nixpkgs.nixlore.dev>
References: <298451@nixpkgs.nixlore.dev> <298451.rc1536712718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298451#discussion_r1536934211
X-GitHub-Login: dwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/hiprand/default.nix b/pkgs/development/rocm-modules/6/hiprand/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +, rocmUpdateScript
> +, cmake
> +, rocm-cmake
> +, clr
> +, rocrand
> +, gtest
> +, gbenchmark
> +, buildTests ? false

Seems like it's trying to `rmdir` a non-empty directory, which is easy enough to fix. 

It's not empty because there's a .cmake file in a `hipRAND` directory:

> /nix/store/9ds4wynjsfzfcmbvyl74sygg6rmaiqih-hiprand-6.0.2/bin
> /nix/store/9ds4wynjsfzfcmbvyl74sygg6rmaiqih-hiprand-6.0.2/bin/hipRAND
> /nix/store/9ds4wynjsfzfcmbvyl74sygg6rmaiqih-hiprand-6.0.2/bin/hipRAND/CTestTestfile.cmake

which seems like it shouldn't be there. Changing to `rm -r`.
