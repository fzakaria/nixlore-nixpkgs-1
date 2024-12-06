From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gyroflow: 1.5.4-2024-09-05 -> 1.6.0
Date: Fri, 06 Dec 2024 18:31:15 +0000
Message-ID: <362262.rc1873823864@nixpkgs.nixlore.dev>
In-Reply-To: <362262.patch.f380d458074b@nixpkgs.nixlore.dev>
References: <362262@nixpkgs.nixlore.dev> <362262.patch.f380d458074b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362262#discussion_r1873823864
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gyroflow/default.nix b/pkgs/applications/video/gyroflow/default.nix
> @@ -1,48 +1,63 @@
> [...]
> +  rustPlatform,
> +  fetchFromGitHub,
> +  makeDesktopItem,
> +  clang,
> +  copyDesktopItems,
> +  patchelf,
> +  pkg-config,
> +  qt6,

I think this allows to replace `gyroflow = qt6Packages.callPackage` with `gyroflow = callPackage` in `all-packages.nix` (for a later move to `pkgs/by-name`).
