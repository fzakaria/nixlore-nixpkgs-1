From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] unstableGitUpdater: Use stableVersion, update to new format, offer hardcoded 0 version
Date: Fri, 12 Jan 2024 20:25:05 +0000
Message-ID: <280501.rc1450894718@nixpkgs.nixlore.dev>
In-Reply-To: <280501.r1818966581@nixpkgs.nixlore.dev>
References: <280501@nixpkgs.nixlore.dev> <280501.r1818966581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280501#discussion_r1450894718
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cegui/default.nix b/pkgs/development/libraries/cegui/default.nix
> @@ -47,6 +47,7 @@ stdenv.mkDerivation {
>  
>    passthru.updateScript = unstableGitUpdater {
>      branch = "v0";
> +    hardcodeZeroVersion = true; # tags have format "vx-y-z", updater lacks logic for converting to dot-separated

Same as `chirp`: Might need post-updater code to convert `x-y-z-unstable-YYYY-MM-DD` into `x.y.z-unstable-YYYY-MM-DD`.
