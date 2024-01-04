From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv/ndk-bundle: fix auto-patching and mandate its success.
Date: Thu, 04 Jan 2024 07:56:08 +0000
Message-ID: <278658.rc1441437467@nixpkgs.nixlore.dev>
In-Reply-To: <278658.patch.e4de24f4ddbc@nixpkgs.nixlore.dev>
References: <278658@nixpkgs.nixlore.dev> <278658.patch.e4de24f4ddbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278658#discussion_r1441437467
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
> @@ -11,22 +11,37 @@ deployAndroidPackage rec {
>    inherit package os;
>    nativeBuildInputs = [ makeWrapper ]
>      ++ lib.optionals stdenv.isLinux [ autoPatchelfHook ];
> -  autoPatchelfIgnoreMissingDeps = true;

AFAICT, if not for `autoPatchelfIgnoreMissingDeps = true;`, build failures would've been noticed a while back.
