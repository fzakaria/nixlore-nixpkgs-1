From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkNugetSource: Remove meta.licenses attribute
Date: Tue, 02 Jan 2024 19:14:54 +0000
Message-ID: <278242.rc1439740742@nixpkgs.nixlore.dev>
In-Reply-To: <278242.patch.928d66083e5b@nixpkgs.nixlore.dev>
References: <278242@nixpkgs.nixlore.dev> <278242.patch.928d66083e5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278242#discussion_r1439740742
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/make-nuget-source/default.nix b/pkgs/build-support/dotnet/make-nuget-source/default.nix
> @@ -3,36 +3,26 @@
> [...]
> -      in lib.flatten (lib.forEach depLicenses (spdx:
> -        lib.optionals (spdx != "") (lib.getLicenseFromSpdxId spdx)
> -      ));
> -    };
> -  };
> -in nuget-source
> +  meta.description = description;
> +} // removeAttrs args [ "name" "description" "deps" ])

We should probably use lib.recursiveUpdate otherwise if meta is passed in, meta.description is always overwritten.
