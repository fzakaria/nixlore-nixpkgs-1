From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Wed, 29 Apr 2026 15:06:16 +0000
Message-ID: <401753.rc3162032305@nixpkgs.nixlore.dev>
In-Reply-To: <401753.rc3109970484@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.rc3109970484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r3162032305
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +      "add_subdirectory(python_pybind11)" "# add_subdirectory(python_pybind11)"
> +  ''
> +  + lib.optionalString (!withPython) ''
> +    # Properly comment out Python bindings
> +    sed -i '/if (SKIP_PYBIND11)/,/endif()/ {
> +      /if (SKIP_PYBIND11)/ s/^/# /
> +      /else()/,/endif()/ s/^/# /
> +    }' CMakeLists.txt

done
