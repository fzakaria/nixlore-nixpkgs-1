From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vst2-sdk: init at 2018-06-11
Date: Fri, 24 Jan 2025 16:37:37 +0000
Message-ID: <376433.rc1928958528@nixpkgs.nixlore.dev>
In-Reply-To: <376433.rc1928950318@nixpkgs.nixlore.dev>
References: <376433@nixpkgs.nixlore.dev> <376433.rc1928950318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376433#discussion_r1928958528
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bespokesynth/package.nix b/pkgs/by-name/be/bespokesynth/package.nix
> @@ -23,6 +23,7 @@
>    libXScrnSaver,
>    libGL,
>    libxcb,
> +  vst-sdk,

No, the package builds (without allowing unfree code) when the option is unset.

That's because the `vst-sdk` argument is filled in by `callPackage`, which doesn't do any license checks, and it's only when `vst-sdk` is evaluated that `mkDerivation` errors out; see `pkgs/stdenv/generic/check-meta.nix`
