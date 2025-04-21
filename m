From: "carlthome" <carlthome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] puredata: fix build on darwin
Date: Mon, 21 Apr 2025 17:57:50 +0000
Message-ID: <400553.rc2052782575@nixpkgs.nixlore.dev>
In-Reply-To: <400553.patch.232a9e935704@nixpkgs.nixlore.dev>
References: <400553@nixpkgs.nixlore.dev> <400553.patch.232a9e935704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400553#discussion_r2052782575
X-GitHub-Login: carlthome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/puredata/default.nix b/pkgs/applications/audio/puredata/default.nix
> @@ -41,12 +42,12 @@ stdenv.mkDerivation rec {
> [...]
>      ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      portmidi
>        portaudio
>      ];
>  
>    configureFlags =
>      [
> -      "--enable-universal"

Potentially we would keep this for linux and only disable if for darwin. Thoughts?

After reading https://msp.ucsd.edu/Pd_documentation/resources/chapter6.htm I guess it's important for compatibility with non-nixpkgs externals, but not fully sure how such setups work.
