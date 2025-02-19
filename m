From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] poco: 1.13.3 -> 1.14.1; fix build with new poco in dependent packages
Date: Wed, 19 Feb 2025 17:21:39 +0000
Message-ID: <383163.rc1962086697@nixpkgs.nixlore.dev>
In-Reply-To: <383163.rc1960571679@nixpkgs.nixlore.dev>
References: <383163@nixpkgs.nixlore.dev> <383163.rc1960571679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383163#discussion_r1962086697
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -1,111 +1,173 @@
> [...]
> +          boost
> +          poco
> +          protobuf
> +        ] ++ (overrides.buildInputs or [ ]);
> +
> +        cmakeFlags = [
> +          "-D g15=OFF"
> +          "-D CMAKE_CXX_STANDARD=17" # protobuf >22 requires C++ 17

applied
