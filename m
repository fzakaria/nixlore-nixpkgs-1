From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schismtracker: 20240809 -> 20241226
Date: Sat, 18 Jan 2025 18:35:10 +0000
Message-ID: <374726.rc1921127285@nixpkgs.nixlore.dev>
In-Reply-To: <374726.patch.8e7f27259cc4@nixpkgs.nixlore.dev>
References: <374726@nixpkgs.nixlore.dev> <374726.patch.8e7f27259cc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374726#discussion_r1921127285
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/schismtracker/default.nix b/pkgs/applications/audio/schismtracker/default.nix
> @@ -38,6 +40,7 @@ stdenv.mkDerivation rec {
>      autoreconfHook
>      perl
>      pkg-config
> +    utf8proc

Wrong `*Inputs`, this should be in `buildInputs`.

To verify this, add `strictDeps = true` to the derivation and try to build it (maybe add it to this in general too).
