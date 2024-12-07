From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gyroflow: 1.5.4-2024-09-05 -> 1.6.0
Date: Sat, 07 Dec 2024 12:25:39 +0000
Message-ID: <362262.rc1874408655@nixpkgs.nixlore.dev>
In-Reply-To: <362262.patch.f380d458074b@nixpkgs.nixlore.dev>
References: <362262@nixpkgs.nixlore.dev> <362262.patch.f380d458074b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362262#discussion_r1874408655
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gyroflow/default.nix b/pkgs/applications/video/gyroflow/default.nix
> @@ -1,50 +1,67 @@
> [...]
> +    qt6.qtbase
> +    qt6.qtdeclarative
> +    qt6.qtsvg
> +  ];
>  
> -  patches = [ ./no-static-zlib.patch ];
> +  postPatch = ''
> +    sed -i '/println!("cargo:rustc-link-lib=static:+whole-archive=z")/d' build.rs

Nixpkgs discourage using `sed`. With `sed` it is not obvious which changes are applied and which are obsolete and do nothing, and when updating the package it is hard to notice that the change needs updating too. This is why Nixpkgs use `substituteInPlace` (https://nixos.org/manual/nixpkgs/stable/#fun-substitute) or patch files. I would have been OK with `substituteInPlace --replace-fail` here, but IMHO patch is clearer (because it explicitly lists all the occurrences of the change) and easier to maintain (I just edit the file under git control and export the diff)
