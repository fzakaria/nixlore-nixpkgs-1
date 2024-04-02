From: "Jo-Blade" <Jo-Blade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papers: init at 45.0-unstable-2024-03-27
Date: Tue, 02 Apr 2024 15:23:09 +0000
Message-ID: <299579.rc1548104479@nixpkgs.nixlore.dev>
In-Reply-To: <299579.rc1545473068@nixpkgs.nixlore.dev>
References: <299579@nixpkgs.nixlore.dev> <299579.rc1545473068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299579#discussion_r1548104479
X-GitHub-Login: Jo-Blade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/papers/package.nix b/pkgs/by-name/pa/papers/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +    owner = "GNOME/Incubator";
> +    repo = "papers";
> +    rev = "4374535f4f5e5cea613b2df7b3dc99e97da27d99";
> +    hash = "sha256-wjLRGENJ+TjXV3JPn/lcqv3DonAsJrC0OiLs1DoNHkc=";
> +  };
> +
> +  cargoDeps = rustPlatform.importCargoLock {
> +    lockFile = "${src}/shell-rs/Cargo.lock";

@jtojnar 
I really don't understand how to package using "fetchCargoTarball" rather than "ImportCargoLock". Everytime I try, I'm stuck with this error message:

```
error: builder for '/nix/store/w3s1ghln36l8czzsqk852ib1cq0qbywb-papers-46.0-unstable-2024-03-27-vendor.tar.gz.drv' failed with exit code 1;
       last 10 log lines:
       > source = "git+https://gitlab.gnome.org/World/Rust/libadwaita-rs.git?branch=master#9f9b3e8026f3cf7d7f1095fe5d0599f4fa78f625"
       > source = "git+https://gitlab.gnome.org/World/Rust/libadwaita-rs.git?branch=master#9f9b3e8026f3cf7d7f1095fe5d0599f4fa78f625"
       > source = "git+https://github.com/gtk-rs/gtk-rs-core?branch=master#8e5054e4daea31be1fe2843d4003a00ccc8b6451"
       > source = "git+https://github.com/gtk-rs/gtk-rs-core?branch=master#8e5054e4daea31be1fe2843d4003a00ccc8b6451"
       >
       > ERROR: The Cargo.lock contains git dependencies
       >
       > This is currently not supported in the fixed-output derivation fetcher.
       > Use cargoLock.lockFile / importCargoLock instead.
       >
       For full logs, run 'nix log /nix/store/w3s1ghln36l8czzsqk852ib1cq0qbywb-papers-46.0-unstable-2024-03-27-vendor.tar.gz.drv'.
error: 1 dependencies of derivation '/nix/store/si8gzmz3n8mn0yjzl7r6c50s6l2h2pcv-papers-46.0-unstable-2024-03-27.drv' failed to build
```

The problem is, the versions used of these dependencies just don't exist inside the cargo registry. So I'm forced to use the git version.

Is there a solution I don't know to package them properly ?
