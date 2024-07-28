From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.nose3: drop
Date: Sun, 28 Jul 2024 23:06:05 +0000
Message-ID: <330741.rc1694354724@nixpkgs.nixlore.dev>
In-Reply-To: <330741.rc1694354177@nixpkgs.nixlore.dev>
References: <330741@nixpkgs.nixlore.dev> <330741.rc1694354177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330741#discussion_r1694354724
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/svtplay-dl/default.nix b/pkgs/tools/misc/svtplay-dl/default.nix
> @@ -30,47 +37,49 @@ stdenv.mkDerivation rec {
> [...]
> -  checkPhase = ''
> -    runHook preCheck
> -
> -    sh scripts/run-tests.sh -2
> -
> -    runHook postCheck
> +    installManPage svtplay-dl.1
> +    makeWrapperArgs+=(--prefix PATH : "${lib.getBin ffmpeg}/bin")

Done.
