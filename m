From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Revert "python3Packages.dynalite-devices: 0.1.48 -> 0.47"
Date: Wed, 17 Jan 2024 02:45:50 +0000
Message-ID: <275472.rc1454402621@nixpkgs.nixlore.dev>
In-Reply-To: <275472.patch.5f3d7262929b@nixpkgs.nixlore.dev>
References: <275472@nixpkgs.nixlore.dev> <275472.patch.5f3d7262929b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275472#discussion_r1454402621
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dynalite-devices/default.nix b/pkgs/development/python-modules/dynalite-devices/default.nix
> @@ -37,6 +37,9 @@ buildPythonPackage rec {
>      "dynalite_devices_lib"
>    ];
>  
> +  # it would use the erroneous tag v0.47
> +  passthru.skipBulkUpdate = false;

Oops.
```suggestion
  passthru.skipBulkUpdate = true;
```
fixed by https://github.com/NixOS/nixpkgs/pull/281444
