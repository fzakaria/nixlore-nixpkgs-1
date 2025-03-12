From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromaprint: add checks
Date: Wed, 12 Mar 2025 12:13:49 +0000
Message-ID: <389190.rc1991362141@nixpkgs.nixlore.dev>
In-Reply-To: <389190.patch.099162f6b57f@nixpkgs.nixlore.dev>
References: <389190@nixpkgs.nixlore.dev> <389190.patch.099162f6b57f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389190#discussion_r1991362141
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chromaprint/package.nix b/pkgs/by-name/ch/chromaprint/package.nix
> @@ -40,12 +42,53 @@ stdenv.mkDerivation rec {
> [...]
> +    ''
> +      runHook preCheck
> +
> +      tests/all_tests
> 
> -  buildInputs = [ ffmpeg ] ++ lib.optionals stdenv.hostPlatform.isDarwin
> -    (with darwin.apple_sdk.frameworks; [ Accelerate CoreGraphics CoreVideo zlib ]);
> +      diff -u <(src/cmd/fpcalc ${exampleAudio}) ${fingerprint}

Should we abort if the has is different?
