From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladspa-sdk: fix test when /tmp is not writable
Date: Fri, 08 Dec 2023 12:26:18 +0000
Message-ID: <272775.rc1420368188@nixpkgs.nixlore.dev>
In-Reply-To: <272775.patch.85b501f46df9@nixpkgs.nixlore.dev>
References: <272775@nixpkgs.nixlore.dev> <272775.patch.85b501f46df9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272775#discussion_r1420368188
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ladspa-sdk/default.nix b/pkgs/applications/audio/ladspa-sdk/default.nix
> @@ -14,6 +14,7 @@ stdenv.mkDerivation rec {
>  
>    patchPhase = ''
>      sed -i 's@/usr/@$(out)/@g'  Makefile
> +    sed -i "s@/tmp/test.wav@$NIX_BUILD_TOP/${sourceRoot}/test.wav@" Makefile

please use `substituteInPlace`
