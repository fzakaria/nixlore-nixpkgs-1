From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] phosh: 0.39.0 -> 0.41.0, feedbackd: 0.2.0 -> 0.4.1, squeekboard: 1.38.0 -> 1.41.0, gmobile: init at 0.2.1
Date: Sun, 18 Aug 2024 15:09:31 +0000
Message-ID: <329938.rc1720997009@nixpkgs.nixlore.dev>
In-Reply-To: <329938.rc1720893259@nixpkgs.nixlore.dev>
References: <329938@nixpkgs.nixlore.dev> <329938.rc1720893259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329938#discussion_r1720997009
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/feedbackd/default.nix b/pkgs/applications/misc/feedbackd/default.nix
> @@ -59,13 +62,16 @@ stdenv.mkDerivation rec {
>      pkg-config
>      vala
>      wrapGAppsHook3
> +    cmake
> +    umockdev

- No idea why but it builds without `cmake` now so I removed it from all the packages
- Moved `umockdev` to `nativeCheckInputs` since it's used for tests
- Removed unnecessary `fetchSubmodules`
