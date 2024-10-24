From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sword: fix crossbuild
Date: Thu, 24 Oct 2024 20:49:18 +0000
Message-ID: <350817.rc1815678730@nixpkgs.nixlore.dev>
In-Reply-To: <350817.rc1815566418@nixpkgs.nixlore.dev>
References: <350817@nixpkgs.nixlore.dev> <350817.rc1815566418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350817#discussion_r1815678730
X-GitHub-Login: greg-hellings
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

 > [bibletime/crosswire-sword-mirror@`ec86f2b`/CMakeLists.txt#L214](https://github.com/bibletime/crosswire-sword-mirror/blob/ec86f2bf9eb84f4a938637e07e2b81a769118c58/CMakeLists.txt#L214) [bibletime/crosswire-sword-mirror@`ec86f2b`/configure.ac#L296](https://github.com/bibletime/crosswire-sword-mirror/blob/ec86f2bf9eb84f4a938637e07e2b81a769118c58/configure.ac#L296) here's the `--protocols`

Ah yes, I forgot we had put in the SFTP conditional before that release.

> 
> For autotools you should add `"ac_cv_prog_CURL_CONFIG=${lib.getDev (curl.override { pslSupport = false; })}/bin/curl-config"` to `configureFlags`
>

This doesn't work. CURL remains undiscovered by autotools.
 
> The reason for not adding to `nativeBuildInputs` is cleanliness
> 
> The `-config` scripts are a leftover from the time when pkg-config(created in 2000) did not yet exist.

Yes, and the SWORD library also dates from that before time. I'm not going to be able to convince the lead developer to forgo use of those curl-config and icu-config in favor of pkg-config at this point. The code is still hosted in Subversion and fixes are sent as patches to a mailing list. Updating to the latest and greatest is not a priority for the project. Stability and extra small library footprint is the main concern.
