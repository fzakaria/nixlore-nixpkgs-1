From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg_7: 7.0 -> 7.0.1
Date: Tue, 04 Jun 2024 04:28:13 +0000
Message-ID: <316998.rc1625326561@nixpkgs.nixlore.dev>
In-Reply-To: <316998.rc1625325624@nixpkgs.nixlore.dev>
References: <316998@nixpkgs.nixlore.dev> <316998.rc1625325624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316998#discussion_r1625326561
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -464,14 +464,6 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    ])
> -    ++ (lib.optionals (lib.versionAtLeast version "7.0") [
> -      {
> -        # Will likely be obsolete in >7.0
> -        name = "fate_avoid_dependency_on_samples";
> -        url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/7b7b7819bd21cc92ac07f6696b0e7f26fa8f9834";
> -        hash = "sha256-TKI289XqtG86Sj9s7mVYvmkjAuRXeK+2cYYEDkg6u6I=";
> -      }

Ohhh, it's the handbrake ffmpeg. Confusingly the same name.

It's still on ABI 7.0, so let's simply keep the patch for now.
