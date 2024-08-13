From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: recommend & redirect to pkgs/by-name in versioning section
Date: Tue, 13 Aug 2024 16:37:58 +0000
Message-ID: <334413.rc1715607404@nixpkgs.nixlore.dev>
In-Reply-To: <334413.patch.34445ddb2de7@nixpkgs.nixlore.dev>
References: <334413@nixpkgs.nixlore.dev> <334413.patch.34445ddb2de7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334413#discussion_r1715607404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -366,9 +366,7 @@ Example: Given a project that has no tags / released versions at all, or applies
>  
>  Because every version of a package in Nixpkgs creates a potential maintenance burden, old versions of a package should not be kept unless there is a good reason to do so. For instance, Nixpkgs contains several versions of GCC because other packages don’t build with the latest version of GCC. Other examples are having both the latest stable and latest pre-release version of a package, or to keep several major releases of an application that differ significantly in functionality.
>  
> -If there is only one version of a package, its Nix expression should be named `e2fsprogs/default.nix`. If there are multiple versions, this should be reflected in the filename, e.g. `e2fsprogs/1.41.8.nix` and `e2fsprogs/1.41.9.nix`. The version in the filename should leave out unnecessary detail. For instance, if we keep the latest Firefox 2.0.x and 3.5.x versions in Nixpkgs, they should be named `firefox/2.0.nix` and `firefox/3.5.nix`, respectively (which, at a given point, might contain versions `2.0.0.20` and `3.5.4`). If a version requires many auxiliary files, you can use a subdirectory for each version, e.g. `firefox/2.0/default.nix` and `firefox/3.5/default.nix`.
> -
> -All versions of a package _must_ be included in `all-packages.nix` to make sure that they evaluate correctly.
> +If there is only one version of a package, its Nix expression should be named (e.g) `pkgs/by-name/xy/xyz/package.nix`. If there are multiple versions, this should be reflected in the attribute name (which is identical to the name of the directory holding the versioned `package.nix` file). E.g. `pkgs/by-name/xy/xyz_1_41_8/package.nix` and `pkgs/by-name/xy/xyz_1_41_9/package.nix`. The version in the directory should leave out unnecessary detail. For instance, if we keep the latest Firefox `2.0.x` and `3.5.x` versions in Nixpkgs, they should be named `pkgs/by-name/fi/firefox_2_0/package.nix` and `pkgs/by-name/fi/firefox_3_5/package.nix`, respectively (which, at a given point, might contain versions `2.0.0.20` and `3.5.4`).

I think the Firefox example could be shortened to firefox_2 and firefox_3. Otherwise LGTM
