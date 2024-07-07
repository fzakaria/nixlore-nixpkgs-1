From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_{13,14,15,16,17,18,git}: commonify the default.nix
Date: Sun, 07 Jul 2024 11:10:19 +0000
Message-ID: <325175.rc1667669837@nixpkgs.nixlore.dev>
In-Reply-To: <325175.patch.80e3c2c5d0d2@nixpkgs.nixlore.dev>
References: <325175@nixpkgs.nixlore.dev> <325175.patch.80e3c2c5d0d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325175#discussion_r1667669837
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +      gitRelease = {
> +        version = "19.0.0-git";
> +        rev = "9b9405621bcc55b74d2177c960c21f62cc95e6fd";
> +        rev-version = "19.0.0-unstable-2024-06-30";
> +        sha256 = "sha256-Tlk+caav7e7H6bha8YQyOl+x2iNk9iH7xKpHQkWQyJ4=";
> +      };
> +    }
> +  ];


There are a couple of ways to implement this and I'm not deadset on anything specific, just adding suggestions.

Suggestion, untested! - feel free to ignore: condensed but possibly a bit opaque:
```nix
versions = {
  "13.0.1".officialRelease.sha256 = "06dv6h5dmvzdxbif2s8njki6h32796v368dyb5945x8gjj72xh7k";
  "14.0.6".officialRelease.sha256 = "sha256-vffu4HilvYwtzwgq+NlS26m65DGbp6OSSne2aje1yJE=";
  "15.0.7".officialRelease.sha256 = "sha256-wjuZQyXQ/jsmvy6y1aksCcEDXGBjuhpgngF3XQJ/T4s=";
  "16.0.6".officialRelease.sha256 = "sha256-fspqSReX+VD+Nl/Cfq+tDcdPtnQPV1IRopNDfd5VtUs=";
  "17.0.6".officialRelease.sha256 = "sha256-8MEDLLhocshmxoEBRSKlJ/GzJ8nfuzQ8qn0X/vLA+ag=";
  "18.1.8".officialRelease.sha256 = "sha256-iiZKMRo/WxJaBXct9GdAcAT3cz9d9pnAcO1mmR6oPNE=";
  "19.0.0-git".gitRelease = {
    rev = "9b9405621bcc55b74d2177c960c21f62cc95e6fd";
    rev-version = "19.0.0-unstable-2024-06-30";
    sha256 = "sha256-Tlk+caav7e7H6bha8YQyOl+x2iNk9iH7xKpHQkWQyJ4=";
  };
}

# ...

llvmPackages = lib.mapAttrs' (version: args: mkPackage (args // { inherit version; })) versions
```

Another thought is to have a mechanism for overriding/extending it: take `llvmVersions` as a parameter defaulting to empty set. Then do `versions // llvmVersions` -- this would potentially allow users to override LLVM versions by putting `llvmVersions = { ... }` in their overlay. The issue I see with this is of keying the `llvmPackage_{version}` on the major version but having the attribute be a full version.
