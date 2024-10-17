From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] present: fix crash caused by dependency
Date: Thu, 17 Oct 2024 10:19:26 +0000
Message-ID: <348837.rc1804503549@nixpkgs.nixlore.dev>
In-Reply-To: <348837.rc1804367102@nixpkgs.nixlore.dev>
References: <348837@nixpkgs.nixlore.dev> <348837.rc1804367102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348837#discussion_r1804503549
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/present/default.nix b/pkgs/misc/present/default.nix
> @@ -1,11 +1,23 @@
> [...]
> +        hash = "sha256-AkYRPLJJLbh1xr5Wl0p8iTMzvybNkokchfYxUc7gnTQ=";
> +      };
> +    });
> +in
>  python3Packages.buildPythonPackage rec {
>    pname = "present";
> -  version = "0.6.0";
> +  version = "0.6.0-fix";

My bad, thought that it would be bad practice to keep version number if anything in the contents change, but I guess hash takes care of that. Fixed.
