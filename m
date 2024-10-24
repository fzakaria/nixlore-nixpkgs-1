From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sword: fix crossbuild
Date: Thu, 24 Oct 2024 20:27:31 +0000
Message-ID: <350817.rc1815657420@nixpkgs.nixlore.dev>
In-Reply-To: <350817.rc1815566418@nixpkgs.nixlore.dev>
References: <350817@nixpkgs.nixlore.dev> <350817.rc1815566418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350817#discussion_r1815657420
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sword/package.nix b/pkgs/by-name/sw/sword/package.nix
> @@ -17,12 +21,28 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  ];
> +  nativeBuildInputs =
> +    [
> +      pkg-config
> +    ]
> +    ++ (lib.optionals stdenv.hostPlatform.isWindows [
> +      autoreconfHook # The Windows patch modifies autotools files
> +      (curl.override { pslSupport = false; }).dev # Provides curl-config

> So you mean things like `curl-config` shouldn't be used by SWORD's autotools scripts?
> 
> I don't believe we're checking it for `--protocols` at all. Only for the library's existence. This override to disable `pslSupport` is only because cross-compiling the curl package for MinGW is broken due to its dependency on libpsl which depends on python3. That package currently fails because it's pulling Windows specific patches and passing them incorrectly to the patches array. Although I've fixed that logic locally, the patch set it pulls is for Python 3.11 instead of 3.12 and won't apply cleanly. Until that patchset (from Fedora's MinGW team) is updated or python3 is dropped from MinGW libpsl builds, we're stuck with this override.
> 
> The only officially supported protocols for SWORD usage of libcurl is FTP, HTTP, and HTTPS, but SWORD just constructs the URL blindly and passes it to libcurl and if it supports the protocol, so be it.

https://github.com/bibletime/crosswire-sword-mirror/blob/ec86f2bf9eb84f4a938637e07e2b81a769118c58/CMakeLists.txt#L214 https://github.com/bibletime/crosswire-sword-mirror/blob/ec86f2bf9eb84f4a938637e07e2b81a769118c58/configure.ac#L296 here's the `--protocols`

For autotools you should add
`"ac_cv_prog_CURL_CONFIG=${lib.getDev (curl.override { pslSupport = false; })}/bin/curl-config"` to `configureFlags`

The reason for not adding to `nativeBuildInputs` is cleanliness

The `-config` scripts are a leftover from the time when pkg-config(created in 2000) did not yet exist.
