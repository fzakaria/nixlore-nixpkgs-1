From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pvsneslib: init at 4.2.0
Date: Sun, 31 Mar 2024 20:58:22 +0000
Message-ID: <300270.rc1545801401@nixpkgs.nixlore.dev>
In-Reply-To: <300270.rc1545463952@nixpkgs.nixlore.dev>
References: <300270@nixpkgs.nixlore.dev> <300270.rc1545463952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300270#discussion_r1545801401
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pvsneslib/default.nix b/pkgs/development/libraries/pvsneslib/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  };
> +
> +  patches = [ ./fixed_makefiles.patch ];
> +
> +  nativeBuildInputs = [ gnumake cmake gcc ];
> +
> +  configurePhase = ''
> +    echo "No configurePhase"

Changed.

Disabled configurePhase because CMake try to configure something (root has no CMakefile) but cmake is required for compiler/wla-dx

Removed unused nativeBuildInputs
