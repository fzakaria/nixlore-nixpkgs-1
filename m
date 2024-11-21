From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pied: init at 0.3.0
Date: Thu, 21 Nov 2024 21:35:12 +0000
Message-ID: <357976.rc1852937801@nixpkgs.nixlore.dev>
In-Reply-To: <357976.rc1852875830@nixpkgs.nixlore.dev>
References: <357976@nixpkgs.nixlore.dev> <357976.rc1852875830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357976#discussion_r1852937801
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pied/package.nix b/pkgs/by-name/pi/pied/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  pubspecLock = lib.importJSON ./pubspec.lock.json;
> +
> +  nativeBuildInputs = [
> +    libunwind
> +    gst_all_1.gstreamermm
> +    orc
> +  ];

Without setting `strictDeps = true`, there's no difference.
Having `strictDeps = true` requires you to be more exact with the types of dependencies your package has.

In short: `nativeBuildInputs` is for build-time-only stuff, `buildInputs` is for non-build-time deps, e.g. packages with shared libraries

In more detail: (though I'm not an expert)
`nativeBuildInputs` is for build-time-only stuff whose executables should be available on the `PATH`. While `buildInputs` is for stuff that would only ever be executed after the build is finished. Because of this things inside `buildInputs` are not added to the `PATH`.

`strictDeps = true` is not required when just building normally, however, if cross-compiling for another system, the contents of `nativeBuildInputs` will only be executable on the build system, while the contents of `buildInputs` will only be able to be run on the system you're building for.
