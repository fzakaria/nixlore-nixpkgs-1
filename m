From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5: 1.14.3 -> 1.14.4.3
Date: Thu, 23 May 2024 08:13:50 +0000
Message-ID: <309595.rc1611221198@nixpkgs.nixlore.dev>
In-Reply-To: <309595.patch.38c661b1aad5@nixpkgs.nixlore.dev>
References: <309595@nixpkgs.nixlore.dev> <309595.patch.38c661b1aad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309595#discussion_r1611221198
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
> @@ -28,21 +28,18 @@ assert !cppSupport || !mpiSupport;
>  let inherit (lib) optional optionals; in

Use of the `optional` and `optionals` defined here is inconsistent within this package as there are also uses of `lib.optional` and `lib.optionals`. I'd like to recommend to remove this definition here and replace uses `optional` and `optionals` with `lib.optional` and `lib.optionals`.
