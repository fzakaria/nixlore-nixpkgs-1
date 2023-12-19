From: "posch" <posch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpich: optional pmix support
Date: Tue, 19 Dec 2023 13:06:27 +0000
Message-ID: <274804.rc1431380306@nixpkgs.nixlore.dev>
In-Reply-To: <274804.rc1430142875@nixpkgs.nixlore.dev>
References: <274804@nixpkgs.nixlore.dev> <274804.rc1430142875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274804#discussion_r1431380306
X-GitHub-Login: posch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
> @@ -5,6 +5,8 @@
>  , ch4backend
>  # Process manager to build
>  , withPm ? "hydra:gforker"
> +, pmix
> +, pmixSupport ? true

You mean "--with-pmix" (not "--with-pm"?) Than yes, --with-pmix takes a ":"-separated list. You can use this to build with support for several pmix versions, e.g. with the current pmix 5 in addition to the widely supported pmix 3.
