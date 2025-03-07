From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shen-sbcl: 3.0.3 -> 39.1
Date: Fri, 07 Mar 2025 14:19:21 +0000
Message-ID: <380807.rc1985136635@nixpkgs.nixlore.dev>
In-Reply-To: <380807.rc1958401031@nixpkgs.nixlore.dev>
References: <380807@nixpkgs.nixlore.dev> <380807.rc1958401031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380807#discussion_r1985136635
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shen-sbcl/package.nix b/pkgs/by-name/sh/shen-sbcl/package.nix
> @@ -1,43 +1,36 @@
> [...]
> -
> +  version = "0-${kernel-version}";
>    nativeBuildInputs = [ sbcl ];
> -
> -  preBuild = ''
> -    ln -s ${shen-sources} kernel
> +  src = fetchzip {
> +    url = "https://www.shenlanguage.org/Download/${kernel-version}.zip";

Based on https://github.com/NixOS/nixpkgs/pull/380807#discussion_r1985125831, I recommend my original suggestion https://github.com/NixOS/nixpkgs/pull/380807#discussion_r1958401031 since a `0-[A-Za-z]` version that isn't `0-unstable-YYYY-MM-DD` could break things
