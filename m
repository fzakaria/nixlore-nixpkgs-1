From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dcgm: 3.2.5 -> 3.3.5, etc.
Date: Wed, 10 Apr 2024 21:10:26 +0000
Message-ID: <292459.rc1560059876@nixpkgs.nixlore.dev>
In-Reply-To: <292459.rc1526982089@nixpkgs.nixlore.dev>
References: <292459@nixpkgs.nixlore.dev> <292459.rc1526982089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292459#discussion_r1560059876
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dcgm/default.nix b/pkgs/os-specific/linux/dcgm/default.nix
> @@ -116,14 +108,18 @@ in gcc11Stdenv.mkDerivation rec {
> [...]
> +
> +    # Dependencies that can be either static or dynamic.
> +    (fmt_9.override { enableShared = !static; }) # DCGM's build uses the static outputs regardless of enableShared
> +    (yaml-cpp.override { inherit static; stdenv = gcc11Stdenv; })
> +
> +    # TODO: Dependencies that DCGM's CMake hard-codes to be static-only.
> +    (jsoncpp.override { enableStatic = true; })
> +    (libevent.override { sslSupport = false; static = true; })

DCGM's CMake isn't nearly flexible enough to support that kind of arbitrary overriding. If we wanted to support that, we'd have a *lot* more work to do (namely, patching DCGM's build system in non-trivial ways). I do not have the bandwidth to find or maintain such a patchset.
